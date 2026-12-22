-- Plan limits (protect the server as free use grows) and daily cleanup of old windows.
-- Limit errors raise 'plan limit'; the app shows them with errPlanLimit.

-- One plan's limit for one resource. null = no limit.
create function private.plan_limit(p_plan text, p_key text) returns int
language sql immutable as $$
  select case p_key
    when 'services'      then case p_plan when 'free' then 1    when 'fair' then 5     else null   end
    when 'slots'         then case p_plan when 'free' then 30   when 'fair' then 500   else 1000   end
    when 'entries'       then case p_plan when 'free' then 500  when 'fair' then 20000 else 100000 end
    when 'windows_month' then case p_plan when 'free' then 4    else null end
    when 'keep_days'     then case p_plan when 'free' then 30   when 'fair' then 180   else 365    end
  end
$$;

-- Most organizations one account may create (stops spam sign-ups filling the database).
create function private.max_orgs_per_user() returns int language sql immutable as $$ select 3 $$;

-- Raises 'plan limit' when the organization already uses its plan's limit for p_key.
create function private.require_under(p_org uuid, p_key text, p_used bigint) returns void
language plpgsql stable set search_path = '' as $$
declare lim int := private.plan_limit(private.plan_of(p_org), p_key);
begin
  if lim is not null and p_used >= lim then raise exception 'plan limit'; end if;
end $$;

-- ---------- create_org: at most 3 organizations per account ----------
create function private.check_org_quota() returns trigger
language plpgsql security definer set search_path = '' as $$
begin
  if new.role = 'admin' and (select count(*) from public.members where user_id = new.user_id and role = 'admin')
       >= private.max_orgs_per_user() then
    raise exception 'plan limit';
  end if;
  return new;
end $$;
create trigger members_org_quota before insert on public.members
  for each row execute function private.check_org_quota();

-- ---------- services ----------
create or replace function public.save_service(p_org uuid, p_id uuid, p_name text, p_branch text,
  p_description text, p_mode text, p_id_label text,
  p_senior_after int default 3, p_senior_share int default 50, p_senior_days int default 90) returns uuid
language plpgsql security definer set search_path = '' as $$
declare s uuid;
begin
  perform private.require_role(p_org, array['admin']);
  perform private.require_mode(p_org, p_mode);
  if p_mode = 'seniority' and nullif(trim(p_id_label), '') is null then raise exception 'id required'; end if;
  if p_id is null then
    perform private.require_under(p_org, 'services', (select count(*) from public.services where org_id = p_org));
    insert into public.services (org_id, name, branch, description, mode, id_label, senior_after, senior_share, senior_days)
      values (p_org, trim(p_name), coalesce(trim(p_branch), ''), coalesce(trim(p_description), ''),
              p_mode, nullif(trim(p_id_label), ''), p_senior_after, p_senior_share, p_senior_days)
      returning id into s;
  else
    update public.services set name = trim(p_name), branch = coalesce(trim(p_branch), ''),
      description = coalesce(trim(p_description), ''), mode = p_mode, id_label = nullif(trim(p_id_label), ''),
      senior_after = p_senior_after, senior_share = p_senior_share, senior_days = p_senior_days
      where id = p_id and org_id = p_org returning id into s;
  end if;
  return s;
end $$;

-- ---------- windows: slots per window and windows per month ----------
create or replace function public.open_window(p_service uuid, p_closes_at timestamptz, p_slots timestamptz[]) returns uuid
language plpgsql security definer set search_path = '' as $$
declare w uuid; sd text; sv public.services; n int := coalesce(array_length(p_slots, 1), 0);
begin
  select * into sv from public.services where id = p_service;
  perform private.require_role(sv.org_id, array['admin']);
  perform private.require_mode(sv.org_id, sv.mode);
  if n not between 1 and 1000 then raise exception 'invalid input'; end if;
  if p_closes_at <= now() then raise exception 'invalid input'; end if;
  perform private.require_under(sv.org_id, 'slots', n - 1);
  perform private.require_under(sv.org_id, 'windows_month',
    (select count(*) from public.windows pw join public.services ps on ps.id = pw.service_id
     where ps.org_id = sv.org_id and pw.created_at > now() - interval '30 days'));
  if exists (select 1 from public.windows where service_id = p_service and drawn_at is null) then
    raise exception 'window already open';
  end if;
  sd := encode(extensions.gen_random_bytes(32), 'hex');
  insert into public.windows (service_id, seed, commit, closes_at)
    values (p_service, sd, private.sha(sd), p_closes_at) returning id into w;
  insert into public.slots (window_id, starts_at) select w, t from unnest(p_slots) t on conflict do nothing;
  return w;
end $$;

-- ---------- entries per window: checked before register runs ----------
create function private.check_entry_quota() returns trigger
language plpgsql security definer set search_path = '' as $$
begin
  perform private.require_under(private.org_of_window(new.window_id), 'entries',
    (select count(*) from public.entries where window_id = new.window_id));
  return new;
end $$;
create trigger entries_quota before insert on public.entries
  for each row execute function private.check_entry_quota();

-- ---------- cleanup: drop drawn windows older than the plan keeps them ----------
-- Entries and slots go with them (on delete cascade). Returns how many windows were removed.
create function private.cleanup() returns int
language plpgsql security definer set search_path = '' as $$
declare n int;
begin
  delete from public.windows pw using public.services ps
  where ps.id = pw.service_id and pw.drawn_at is not null
    and pw.closes_at < now() - make_interval(days => private.plan_limit(private.plan_of(ps.org_id), 'keep_days'))
    and not exists (select 1 from public.slots sl where sl.window_id = pw.id and sl.starts_at > now());
  get diagnostics n = row_count;
  return n;
end $$;

create extension if not exists pg_cron;
select cron.schedule('fair-queue-cleanup', '17 3 * * *', 'select private.cleanup()');

-- ---------- grants: only the functions named here ----------
revoke all on function private.plan_limit, private.max_orgs_per_user, private.require_under,
  private.check_org_quota, private.check_entry_quota, private.cleanup from public, anon, authenticated;
revoke all on function public.save_service, public.open_window from public, anon;
grant execute on function public.save_service, public.open_window to authenticated;
