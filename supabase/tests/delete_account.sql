-- Checks delete_my_account: removes the caller, their entries, and orgs where they are the only admin; keeps shared orgs (rolls back).
begin;
insert into auth.users (id, email) values ('00000000-0000-0000-0000-0000000000a1', 'a1@t.io'), ('00000000-0000-0000-0000-0000000000a2', 'a2@t.io');
create function pg_temp.as_user(u uuid) returns void language sql as $$
  select set_config('request.jwt.claim.sub', u::text, true), set_config('request.jwt.claims', json_build_object('sub', u, 'role', 'authenticated')::text, true) $$;
select pg_temp.as_user('00000000-0000-0000-0000-0000000000a1');
set local role authenticated;
select public.create_org('solo-org', 'Solo', '') is not null as solo, public.create_org('shared-org', 'Shared', '') is not null as shared;
reset role;
create temp table ids as select id from public.organizations where slug = 'shared-org';
grant select on ids to authenticated;
set local role authenticated;
select public.add_member((select id from ids), 'a2@t.io', 'admin');
reset role;
insert into public.entries (window_id, fingerprint, user_id, display_name)
  select public.open_window(public.save_service((select id from ids), null, 'Shared svc', '', '', 'fifo', null),
         now() + interval '1 day', array[now() + interval '2 days']), 'fp1', '00000000-0000-0000-0000-0000000000a1', 'A one'
  from (select pg_temp.as_user('00000000-0000-0000-0000-0000000000a2')) x;
select pg_temp.as_user('00000000-0000-0000-0000-0000000000a1');
set local role authenticated;
select public.delete_my_account();
reset role;
select (select count(*) from auth.users where email = 'a1@t.io') as user_left,
       (select count(*) from public.organizations where slug = 'solo-org') as solo_left,
       (select count(*) from public.organizations where slug = 'shared-org') as shared_kept,
       (select count(*) from public.entries where user_id = '00000000-0000-0000-0000-0000000000a1') as entries_left;
set local role anon;
do $$ begin perform public.delete_my_account(); raise notice 'anon allowed'; exception when others then raise notice 'anon: %', sqlerrm; end $$;
rollback;
