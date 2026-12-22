-- Checks plans and seniority mode: run with psql against the local database (rolls back).
begin;
create temp table r (k text, v text);
grant all on r to authenticated;
create function pg_temp.as_user(u uuid) returns void language sql as $$
  select set_config('request.jwt.claim.sub', u::text, true), set_config('request.jwt.claims', json_build_object('sub', u, 'role', 'authenticated')::text, true) $$;
insert into auth.users (id, email) select ('00000000-0000-0000-0000-00000000000' || i)::uuid, 'p' || i || '@t.io' from generate_series(0, 7) i;
-- admin = user 0
select pg_temp.as_user('00000000-0000-0000-0000-000000000000');
set local role authenticated;
do $$ declare o uuid; begin
  o := public.create_org('plan-test', 'Plan test', '');
  insert into r values ('org', o);
  begin perform public.save_service(o, null, 'Lottery svc', '', '', 'lottery', 'ID'); insert into r values ('free_lottery', 'allowed');
  exception when others then insert into r values ('free_lottery', sqlerrm); end;
  perform public.save_service(o, null, 'FIFO svc', '', '', 'fifo', null); insert into r values ('free_fifo', 'allowed');
end $$;
reset role;
select public.set_org_plan((select v::uuid from r where k = 'org'), 'seniority', now() + interval '30 days', 'tok1', 'fq_seniority_monthly');
select pg_temp.as_user('00000000-0000-0000-0000-000000000000');
set local role authenticated;
do $$ declare o uuid := (select v::uuid from r where k = 'org'); s uuid; begin
  s := public.save_service(o, null, 'Senior svc', '', '', 'seniority', 'ID', 2, 50, 90);
  insert into r values ('svc', s);
end $$;
reset role;
-- 8 windows, 2 slots each, 7 people (users 1..7) register every time.
do $$ declare s uuid := (select v::uuid from r where k = 'svc'); w uuid; i int; u int; mx int := 0; cur int;
begin
  for i in 1..9 loop
    perform pg_temp.as_user('00000000-0000-0000-0000-000000000000');
    w := public.open_window(s, now() + interval '1 day', array[now() + make_interval(days => 2, hours => i), now() + make_interval(days => 2, hours => i, mins => 30)]);
    for u in 1..7 loop
      perform pg_temp.as_user(('00000000-0000-0000-0000-00000000000' || u)::uuid);
      perform public.register(w, 'Person ' || u, 'ID-' || u);
    end loop;
    perform pg_temp.as_user('00000000-0000-0000-0000-000000000000');
    perform public.draw(w);
    update public.windows set drawn_at = now() - make_interval(days => 10 - i) where id = w;
    insert into r select 'win' || i, string_agg(display_name || ' L' || losses || ' P' || priority || case when slot_id is not null then ' *' else '' end, ', ' order by rank)
      from public.entries where window_id = w;
    if i = 5 then insert into r values ('board5', public.get_window(w)::text); end if;
    select max(losses) into cur from public.entries where window_id = w; mx := greatest(mx, cur);
  end loop;
  insert into r values ('max_losses_seen', mx);
end $$;
-- no-show: winner of the last window misses it; their next registration is refused
do $$ declare s uuid := (select v::uuid from r where k = 'svc'); w uuid; lastw uuid; c text; who int; begin
  select id into lastw from public.windows where service_id = s order by created_at desc limit 1;
  select private.code(fingerprint), right(user_id::text, 1)::int into c, who from public.entries where window_id = lastw and slot_id is not null limit 1;
  update public.slots sl set starts_at = now() - interval '1 hour' from public.entries e where e.slot_id = sl.id and e.window_id = lastw and private.code(e.fingerprint) = c;
  perform pg_temp.as_user('00000000-0000-0000-0000-000000000000');
  insert into r values ('mark_no_show', public.mark_no_show(lastw, c));
  w := public.open_window(s, now() + interval '1 day', array[now() + interval '3 days']);
  perform pg_temp.as_user(('00000000-0000-0000-0000-00000000000' || who)::uuid);
  begin perform public.register(w, 'Person', 'ID-' || who); insert into r values ('no_show_register', 'allowed');
  exception when others then insert into r values ('no_show_register', sqlerrm); end;
end $$;
select k, v from r where k <> 'org' and k <> 'svc';
rollback;
