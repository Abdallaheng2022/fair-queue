-- Checks every customer/admin path of the core flow (register, draw, verify, counter, cancel, access): run with psql locally (rolls back).
begin;
create temp table r (k text, v text);
grant all on r to authenticated, anon;
create function pg_temp.as_user(u uuid) returns void language sql as $$
  select set_config('request.jwt.claim.sub', u::text, true), set_config('request.jwt.claims', json_build_object('sub', u, 'role', 'authenticated')::text, true) $$;
create function pg_temp.u(i int) returns uuid language sql as $$ select ('00000000-0000-0000-0000-0000000000' || lpad(i::text, 2, '0'))::uuid $$;
create function pg_temp.g(key text) returns uuid language sql as $$ select v::uuid from r where k = key $$;
-- Runs a statement as a user and records its result or error.
create function pg_temp.t(label text, who int, q text) returns void language plpgsql as $$
declare res text;
begin
  perform pg_temp.as_user(pg_temp.u(who));
  execute 'set local role authenticated';
  begin execute q into res; insert into r values (label, coalesce(res, 'ok'));
  exception when others then insert into r values (label, sqlerrm); end;
  execute 'reset role';
end $$;
insert into auth.users (id, email) select pg_temp.u(i), 'c' || i || '@t.io' from generate_series(0, 12) i;
-- user 0 = admin, user 1 = staff, users 2..12 = customers
select pg_temp.as_user(pg_temp.u(0));
set local role authenticated;
do $$ declare o uuid; begin
  o := public.create_org('core-test', 'Core test', ''); insert into r values ('org', o);
  insert into r values ('svc', public.save_service(o, null, 'Visa', '', '', 'fifo', 'Passport'));
  perform public.add_member(o, 'c1@t.io', 'staff');
end $$;
reset role;
select public.set_org_plan(pg_temp.g('org'), 'fair', now() + interval '30 days', null, null);
select pg_temp.t('open_past_close', 0, format($q$select public.open_window(%L, now() - interval '1 hour', array[now() + interval '2 days'])$q$, pg_temp.g('svc')));
select pg_temp.t('customer_opens', 2, format($q$select public.open_window(%L, now() + interval '1 day', array[now() + interval '2 days'])$q$, pg_temp.g('svc')));
select pg_temp.t('open', 0, format($q$select public.open_window(%L, now() + interval '1 day', array[now() + interval '2 days', now() + interval '2 days 30 min', now() + interval '2 days 60 min'])$q$, pg_temp.g('svc')));
insert into r select 'win', v from r where k = 'open';
select pg_temp.t('second_window_same_time', 0, format($q$select public.open_window(%L, now() + interval '1 day', array[now() + interval '3 days'])$q$, pg_temp.g('svc')));
-- registration
select pg_temp.t('register_ok', 2, format($q$select public.register(%L, 'Ali Ahmed', 'a 123 45')$q$, pg_temp.g('win')));
select pg_temp.t('same_account_again', 2, format($q$select public.register(%L, 'Ali Ahmed', 'B99999')$q$, pg_temp.g('win')));
select pg_temp.t('same_id_other_account', 3, format($q$select public.register(%L, 'Other', 'A12345')$q$, pg_temp.g('win')));
select pg_temp.t('name_too_short', 3, format($q$select public.register(%L, 'A', 'C11111')$q$, pg_temp.g('win')));
select pg_temp.t('id_too_short', 3, format($q$select public.register(%L, 'Sara', 'C1')$q$, pg_temp.g('win')));
select pg_temp.t('register_' || i, i, format($q$select public.register(%L, 'Person %s', 'ID%s000')$q$, pg_temp.g('win'), i, i)) from generate_series(3, 7) i;
-- inside one transaction now() never moves: space registrations out to keep their real order
update public.entries e set created_at = now() + make_interval(secs => x.n) from (select id, row_number() over (order by email) n from auth.users) x where x.id = e.user_id;
select pg_temp.t('unknown_window', 3, $q$select public.register(gen_random_uuid(), 'Sara', 'C11111')$q$);
insert into r select 'attempts_vs_accepted', attempts || ' / ' || (select count(*) from public.entries where window_id = pg_temp.g('win')) from public.windows where id = pg_temp.g('win');
select pg_temp.t('seed_hidden_before_draw', 2, format($q$select coalesce(public.get_window(%L)->>'seed', 'hidden')$q$, pg_temp.g('win')));
-- direct table access is blocked
select pg_temp.t('read_entries_table', 2, $q$select count(*)::text from public.entries$q$);
select pg_temp.t('write_entries_table', 2, format($q$insert into public.entries (window_id, fingerprint, user_id, display_name) values (%L, 'x', auth.uid(), 'Hack') returning 'inserted'$q$, pg_temp.g('win')));
select pg_temp.t('read_private_schema', 2, $q$select count(*)::text from private.config$q$);
-- draw
select pg_temp.t('customer_draws', 2, format($q$select public.draw(%L)$q$, pg_temp.g('win')));
select pg_temp.t('staff_draws', 1, format($q$select public.draw(%L)$q$, pg_temp.g('win')));
select pg_temp.t('admin_draws', 0, format($q$select public.draw(%L)$q$, pg_temp.g('win')));
insert into r select 'ranks_before_redraw', string_agg(fingerprint || rank, ',' order by fingerprint) from public.entries where window_id = pg_temp.g('win');
select pg_temp.t('draw_again', 0, format($q$select public.draw(%L)$q$, pg_temp.g('win')));
insert into r select 'redraw_changes_nothing', (string_agg(fingerprint || rank, ',' order by fingerprint) = (select v from r where k = 'ranks_before_redraw'))::text from public.entries where window_id = pg_temp.g('win');
insert into r select 'slots_given', count(*) filter (where slot_id is not null) || ' of ' || count(*) from public.entries where window_id = pg_temp.g('win');
insert into r select 'fifo_order_kept', (array_agg(display_name order by rank))[1:3]::text from public.entries where window_id = pg_temp.g('win');
insert into r select 'commit_matches_seed', (commit = private.sha(seed))::text from public.windows where id = pg_temp.g('win');
select pg_temp.t('register_after_draw', 8, format($q$select public.register(%L, 'Late', 'L12345')$q$, pg_temp.g('win')));
-- counter check: the code works only with its owner's ID
insert into r select 'code2', private.code(fingerprint) from public.entries where window_id = pg_temp.g('win') and user_id = pg_temp.u(2);
select pg_temp.t('counter_right_id', 1, format($q$select public.check_counter(%L, %L, 'A12345')->>'ok'$q$, pg_temp.g('win'), (select v from r where k = 'code2')));
select pg_temp.t('counter_other_id', 1, format($q$select public.check_counter(%L, %L, 'ID3000')->>'ok'$q$, pg_temp.g('win'), (select v from r where k = 'code2')));
select pg_temp.t('counter_wrong_code', 1, format($q$select public.check_counter(%L, 'ZZZZZZ', 'A12345')->>'ok'$q$, pg_temp.g('win')));
select pg_temp.t('customer_uses_counter', 3, format($q$select public.check_counter(%L, %L, 'A12345')->>'ok'$q$, pg_temp.g('win'), (select v from r where k = 'code2')));
select pg_temp.t('my_code_visible', 2, format($q$select (public.get_window(%L)->'my'->>'code' is not null)::text$q$, pg_temp.g('win')));
select pg_temp.t('others_codes_hidden', 3, format($q$select (public.get_window(%L)::text like '%%' || %L || '%%')::text$q$, pg_temp.g('win'), (select v from r where k = 'code2')));
-- cancelling passes the slot to the next in line
select pg_temp.t('customer_cancels_other', 3, format($q$select public.cancel_entry(%L, (select fingerprint from public.entries where user_id = %L limit 1))$q$, pg_temp.g('win'), pg_temp.u(2)));
insert into r select 'next_in_line', display_name from public.entries where window_id = pg_temp.g('win') and rank = 4;
select pg_temp.t('cancel_mine', 2, format($q$select public.cancel_mine(%L)$q$, pg_temp.g('win')));
insert into r select 'next_got_slot', (slot_id is not null)::text from public.entries where window_id = pg_temp.g('win') and rank = 4;
select pg_temp.t('cancelled_code_dead', 1, format($q$select public.check_counter(%L, %L, 'A12345')->>'ok'$q$, pg_temp.g('win'), (select v from r where k = 'code2')));
select pg_temp.t('my_entries', 2, $q$select json_array_length(public.my_entries())::text$q$);
-- anonymous visitors: may look, may not act
set local role anon;
select set_config('request.jwt.claims', '{"role":"anon"}', true), set_config('request.jwt.claim.sub', '', true);
do $$ begin insert into r values ('anon_get_org', (public.get_org('core-test') is not null)::text);
  exception when others then insert into r values ('anon_get_org', sqlerrm); end $$;
do $$ begin perform public.register(pg_temp.g('win'), 'Anon', 'X12345'); insert into r values ('anon_register', 'allowed');
  exception when others then insert into r values ('anon_register', sqlerrm); end $$;
reset role;
select k, v from r where k not in ('org', 'svc', 'win', 'open', 'code2', 'ranks_before_redraw');
rollback;
