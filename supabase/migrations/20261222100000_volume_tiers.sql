-- Volume tiers: the price follows how many customers an organization serves each month.
-- Customers are never turned away; an organization over its plan gets a grace period, then must
-- upgrade before opening new windows. Limits live in a table so they can change without an app release.

-- ---------- a fourth, larger plan ----------
alter table public.organizations drop constraint organizations_plan_check;
alter table public.organizations
  add constraint organizations_plan_check check (plan in ('free', 'fair', 'seniority', 'business')),
  add column over_since timestamptz;   -- first time this month the organization was seen over its plan

-- ---------- limits table: edit these rows to change a plan (null = no limit) ----------
create table private.plan_limits (
  plan text not null,
  key text not null,
  value int,
  primary key (plan, key)
);
insert into private.plan_limits (plan, key, value) values
  ('free', 'month_entries', 200),   ('fair', 'month_entries', 1000),
  ('seniority', 'month_entries', 5000), ('business', 'month_entries', 20000),
  ('free', 'services', 1),   ('fair', 'services', 5),   ('seniority', 'services', 20),   ('business', 'services', null),
  ('free', 'slots', 30),     ('fair', 'slots', 500),    ('seniority', 'slots', 1000),    ('business', 'slots', 1000),
  ('free', 'windows_month', 4), ('fair', 'windows_month', null), ('seniority', 'windows_month', null), ('business', 'windows_month', null),
  ('free', 'keep_days', 30), ('fair', 'keep_days', 180), ('seniority', 'keep_days', 365), ('business', 'keep_days', 365);

-- Days an organization over its monthly limit may still open windows.
create function private.grace_days() returns int language sql immutable as $$ select 7 $$;

-- One plan's limit for one resource, read from private.plan_limits. null = no limit.
create or replace function private.plan_limit(p_plan text, p_key text) returns int
language sql stable security definer set search_path = '' as $$
  select value from private.plan_limits where plan = p_plan and key = p_key
$$;

-- Modes per plan: the business plan has everything the seniority plan has.
create or replace function private.require_mode(p_org uuid, p_mode text) returns void
language plpgsql stable set search_path = '' as $$
declare p text := private.plan_of(p_org);
begin
  if not (p_mode = 'fifo'
       or (p_mode in ('lottery', 'weighted') and p in ('fair', 'seniority', 'business'))
       or (p_mode = 'seniority' and p in ('seniority', 'business'))) then
    raise exception 'plan required';
  end if;
end $$;

-- ---------- customers are never refused: drop the per-window entry cap ----------
drop trigger entries_quota on public.entries;
drop function private.check_entry_quota();

-- Registrations this calendar month across all of the organization's services.
create function private.month_entries(p_org uuid) returns int
language sql stable security definer set search_path = '' as $$
  select count(*)::int from public.entries e
  join public.windows w on w.id = e.window_id
  join public.services s on s.id = w.service_id
  where s.org_id = p_org and e.created_at >= date_trunc('month', now())
$$;

-- Starts, clears or enforces the grace period. Raises 'plan limit' once the grace period is over.
create function private.check_volume(p_org uuid) returns void
language plpgsql security definer set search_path = '' as $$
declare lim int := private.plan_limit(private.plan_of(p_org), 'month_entries');
  since timestamptz;
begin
  select over_since into since from public.organizations where id = p_org;
  if since is not null and since < date_trunc('month', now()) then since := null; end if;   -- new month, fresh start
  if lim is null or private.month_entries(p_org) <= lim then
    since := null;
  elsif since is null then
    since := now();
  elsif since < now() - make_interval(days => private.grace_days()) then
    raise exception 'plan limit';
  end if;
  update public.organizations set over_since = since where id = p_org and over_since is distinct from since;
end $$;

-- Opening a window is the only place the monthly volume is enforced.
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
  perform private.check_volume(sv.org_id);
  if exists (select 1 from public.windows where service_id = p_service and drawn_at is null) then
    raise exception 'window already open';
  end if;
  sd := encode(extensions.gen_random_bytes(32), 'hex');
  insert into public.windows (service_id, seed, commit, closes_at)
    values (p_service, sd, private.sha(sd), p_closes_at) returning id into w;
  insert into public.slots (window_id, starts_at) select w, t from unnest(p_slots) t on conflict do nothing;
  return w;
end $$;

-- ---------- what the app shows ----------
-- This month's usage for an organization's admin: plan, registrations, limit and grace deadline.
create function public.org_usage(p_org uuid) returns json
language plpgsql stable security definer set search_path = '' as $$
declare p text; lim int; since timestamptz;
begin
  perform private.require_role(p_org, array['admin']);
  p := private.plan_of(p_org);
  lim := private.plan_limit(p, 'month_entries');
  select over_since into since from public.organizations where id = p_org;
  if since < date_trunc('month', now()) then since := null; end if;
  return json_build_object('plan', p, 'used', private.month_entries(p_org), 'limit', lim,
    'grace_until', since + make_interval(days => private.grace_days()));
end $$;

-- Monthly registrations included in each plan, for the plans screen (public: no private data).
create function public.plan_volumes() returns json
language sql stable security definer set search_path = '' as $$
  select json_object_agg(plan, value) from private.plan_limits where key = 'month_entries'
$$;

-- ---------- grants: only the functions named here ----------
revoke all on function private.plan_limit, private.grace_days, private.month_entries, private.check_volume
  from public, anon, authenticated;
revoke all on function public.open_window, public.org_usage, public.plan_volumes from public, anon;
grant execute on function public.open_window, public.org_usage, public.plan_volumes to authenticated;
