-- Checks that a window keeps its opening rules, a lapsed plan keeps its history for a while, renewals can be
-- looked up by the server only, and account deletion spares other apps: run with psql locally (rolls back).
-- Every line must read 'ok'.
begin;
create temp table r (n serial, k text, ok boolean);
create function pg_temp.u(i int) returns uuid language sql as $$ select ('00000000-0000-0000-0000-0000000000' || lpad(i::text, 2, '0'))::uuid $$;
create function pg_temp.a(i int) returns void language sql as $$ select set_config('request.jwt.claim.sub', pg_temp.u(i)::text, true), set_config('request.jwt.claims', json_build_object('sub', pg_temp.u(i), 'role', 'authenticated')::text, true) $$;
insert into auth.users (id, email) select pg_temp.u(i), 'f' || i || '@t.io' from generate_series(0, 12) i;
-- stands in for another app's table on the same project
create table public.other_app_profiles (id uuid primary key references auth.users on delete cascade);
insert into public.other_app_profiles values (pg_temp.u(2));
do $$ declare o uuid; s uuid; w uuid; w2 uuid; c text; j json; seed text; begin
  perform pg_temp.a(0);
  o := public.create_org('rules-test', 'Rules test', '');
  perform public.set_org_plan(o, 'seniority', now() + interval '30 days', 'tok-r', 'fq_seniority_monthly');
  s := public.save_service(o, null, 'Svc', '', '', 'lottery', 'ID');
  w := public.open_window(s, now() + interval '1 day', array[now() + interval '2 days', now() + interval '3 days']);
  for i in 1..12 loop perform pg_temp.a(i); perform public.register(w, 'P' || i || ' x', 'ID-' || i); end loop;

  -- the admin switches the service to first come, first served without an ID while the window is open
  perform pg_temp.a(0);
  perform public.save_service(o, s, 'Svc', '', '', 'fifo', null);
  j := public.get_window(w);
  insert into r (k, ok) values ('open window keeps mode and id', j->>'mode' = 'lottery' and j->>'id_label' = 'ID');
  j := public.get_org('rules-test')->'services'->0;
  insert into r (k, ok) values ('org page shows both modes', j->>'mode' = 'fifo' and j->'window'->>'mode' = 'lottery');
  perform public.draw(w);
  select windows.seed into seed from public.windows where id = w;
  insert into r (k, ok) select 'draw still follows the lottery',
    array_agg(fingerprint order by rank) = array_agg(fingerprint order by private.score(seed, fingerprint, weight) collate "C")
    from public.entries where window_id = w;
  select private.code(fingerprint) into c from public.entries where window_id = w and rank = 1;
  insert into r (k, ok) values ('counter still checks the ID', public.check_counter(w, c, 'WRONG')->>'ok' = 'false');
  w2 := public.open_window(s, now() + interval '1 day', array[now() + interval '2 days']);
  insert into r (k, ok) select 'next window uses the new rules', mode = 'fifo' and id_label is null from public.windows where id = w2;

  -- retention after a lapse
  update public.windows set closes_at = now() - interval '40 days' where id = w;
  update public.slots set starts_at = starts_at - interval '45 days' where window_id = w;
  update public.organizations set plan_until = now() - interval '1 day' where id = o;
  perform private.cleanup();
  insert into r (k, ok) values ('history kept just after a lapse', exists (select 1 from public.windows where id = w));
  insert into r (k, ok) values ('modes still need an active plan', private.plan_of(o) = 'free');
  update public.organizations set plan_until = now() - interval '31 days' where id = o;
  perform private.cleanup();
  insert into r (k, ok) values ('history goes 30 days after a lapse', not exists (select 1 from public.windows where id = w));

  -- renewals
  insert into r (k, ok) select 'server finds the purchase', array_agg(token) = array['tok-r'] from public.org_purchases(o);
  insert into r (k, ok) values ('clients cannot list purchases', not has_function_privilege('authenticated', 'public.org_purchases(uuid)', 'execute')
    and not has_function_privilege('anon', 'public.org_purchases(uuid)', 'execute')
    and has_function_privilege('service_role', 'public.org_purchases(uuid)', 'execute'));

  -- account deletion: user 1 is only here, user 2 also uses the other app
  w := w2;
  perform pg_temp.a(1); perform public.register(w, 'P1 x', null); perform public.delete_my_account();
  perform pg_temp.a(2); perform public.register(w, 'P2 x', null); perform public.delete_my_account();
  insert into r (k, ok) values ('user only here is deleted', not exists (select 1 from auth.users where id = pg_temp.u(1)));
  insert into r (k, ok) values ('user of another app keeps sign-in and data', exists (select 1 from auth.users where id = pg_temp.u(2))
    and exists (select 1 from public.other_app_profiles where id = pg_temp.u(2)));
  insert into r (k, ok) values ('their data here is gone', not exists (select 1 from public.entries where user_id in (pg_temp.u(1), pg_temp.u(2))));
end $$;
select k, case when ok then 'ok' else 'FAILED' end from r order by n;
rollback;
