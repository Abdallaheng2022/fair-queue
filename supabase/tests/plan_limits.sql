-- Checks plan limits, volume tiers with grace period, the 3-orgs quota and cleanup: run with psql locally (rolls back).
begin;
create temp table r (k text, v text);
grant all on r to authenticated;
create function pg_temp.as_user(u uuid) returns void language sql as $$
  select set_config('request.jwt.claim.sub', u::text, true), set_config('request.jwt.claims', json_build_object('sub', u, 'role', 'authenticated')::text, true) $$;
create function pg_temp.slots(n int) returns timestamptz[] language sql as $$
  select array_agg(now() + interval '2 days' + make_interval(mins => 10 * i)) from generate_series(1, n) i $$;
-- Opens a window as the admin; records 'allowed' or the error, then closes it so the next can open.
create function pg_temp.try_open(label text) returns void language plpgsql as $$
begin
  perform pg_temp.as_user('00000000-0000-0000-0000-000000000000');
  perform public.open_window((select v::uuid from r where k = 'svc'), now() + interval '1 day', pg_temp.slots(2));
  update public.windows set drawn_at = now() where service_id = (select v::uuid from r where k = 'svc') and drawn_at is null;
  insert into r values (label, 'allowed');
exception when others then insert into r values (label, sqlerrm);
end $$;
insert into auth.users (id, email) select ('00000000-0000-0000-0000-00000000000' || i)::uuid, 'p' || i || '@t.io' from generate_series(0, 2) i;
select pg_temp.as_user('00000000-0000-0000-0000-000000000000');
set local role authenticated;
do $$ declare o uuid; s uuid; w uuid; begin
  o := public.create_org('limit-test', 'Limit test', '');
  insert into r values ('org', o);
  s := public.save_service(o, null, 'One', '', '', 'fifo', null);
  insert into r values ('svc', s);
  begin perform public.save_service(o, null, 'Two', '', '', 'fifo', null); insert into r values ('free_2nd_service', 'allowed');
  exception when others then insert into r values ('free_2nd_service', sqlerrm); end;
  begin perform public.open_window(s, now() + interval '1 day', pg_temp.slots(31)); insert into r values ('free_31_slots', 'allowed');
  exception when others then insert into r values ('free_31_slots', sqlerrm); end;
  w := public.open_window(s, now() + interval '1 day', pg_temp.slots(30));
  insert into r values ('win', w);
  perform public.create_org('limit-two', 'Two', ''); perform public.create_org('limit-three', 'Three', '');
  begin perform public.create_org('limit-four', 'Four', ''); insert into r values ('4th_org', 'allowed');
  exception when others then insert into r values ('4th_org', sqlerrm); end;
end $$;
reset role;
-- 205 people already registered this month (over the free 200), then 2 more real customers register.
insert into auth.users (id, email) select gen_random_uuid(), 'fill' || i || '@t.io' from generate_series(1, 205) i;
insert into public.entries (window_id, fingerprint, user_id, display_name)
  select (select v::uuid from r where k = 'win'), 'fp' || row_number() over (), id, 'Filler' from auth.users where email like 'fill%';
select pg_temp.as_user('00000000-0000-0000-0000-000000000001');
set local role authenticated;
do $$ begin insert into r values ('customer_206_registers', public.register((select v::uuid from r where k = 'win'), 'Person one', null)::text); end $$;
reset role;
update public.windows set drawn_at = now() where id = (select v::uuid from r where k = 'win');
-- over the limit: the first window starts the grace period and is allowed
select pg_temp.try_open('over_limit_day_0');
insert into r select 'usage_day_0', public.org_usage((select v::uuid from r where k = 'org'))::text
  from (select pg_temp.as_user('00000000-0000-0000-0000-000000000000')) x;
-- 8 days later the grace period is over
update public.organizations set over_since = now() - interval '8 days' where id = (select v::uuid from r where k = 'org');
select pg_temp.try_open('over_limit_day_8');
-- upgrading to fair (1000 a month) clears it
select public.set_org_plan((select v::uuid from r where k = 'org'), 'fair', now() + interval '30 days', null, null);
select pg_temp.try_open('after_upgrade');
insert into r values ('over_since_after_upgrade', coalesce((select over_since::text from public.organizations where id = (select v::uuid from r where k = 'org')), 'cleared'));
-- business plan allows the seniority mode
select public.set_org_plan((select v::uuid from r where k = 'org'), 'business', now() + interval '30 days', null, null);
do $$ begin perform pg_temp.as_user('00000000-0000-0000-0000-000000000000');
  perform public.save_service((select v::uuid from r where k = 'org'), null, 'Senior', '', '', 'seniority', 'ID'); insert into r values ('business_seniority', 'allowed');
exception when others then insert into r values ('business_seniority', sqlerrm); end $$;
insert into r values ('plan_volumes', public.plan_volumes()::text);
-- changing a limit in the table takes effect at once
update private.plan_limits set value = 300 where plan = 'free' and key = 'month_entries';
insert into r values ('free_after_edit', public.plan_volumes()->>'free');
-- cleanup: a free-plan window that closed 40 days ago goes.
select public.set_org_plan((select v::uuid from r where k = 'org'), 'free', null, null, null);
update public.windows set closes_at = now() - interval '40 days' where id = (select v::uuid from r where k = 'win');
update public.slots set starts_at = starts_at - interval '45 days' where window_id = (select v::uuid from r where k = 'win');
insert into r values ('cleanup_removed_old', (select private.cleanup() >= 1)::text);
insert into r values ('cron_job', (select schedule from cron.job where jobname = 'fair-queue-cleanup'));
select k, v from r where k not in ('org', 'svc', 'win');
rollback;
