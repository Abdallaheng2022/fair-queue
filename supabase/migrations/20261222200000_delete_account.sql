-- Lets a signed-in user delete their own account (required by Google Play).

-- Deletes the caller's account: their entries and memberships go with it (on delete cascade),
-- and so does every organization where they are the only admin, with its services, windows and purchases.
create function public.delete_my_account() returns void
language plpgsql security definer set search_path = '' as $$
declare u uuid := auth.uid();
begin
  if u is null then raise exception 'sign in required'; end if;
  delete from public.organizations o
  where exists (select 1 from public.members m where m.org_id = o.id and m.user_id = u and m.role = 'admin')
    and not exists (select 1 from public.members m where m.org_id = o.id and m.user_id <> u and m.role = 'admin');
  delete from auth.users where id = u;
end $$;

revoke all on function public.delete_my_account from public, anon, authenticated;
grant execute on function public.delete_my_account to authenticated;
