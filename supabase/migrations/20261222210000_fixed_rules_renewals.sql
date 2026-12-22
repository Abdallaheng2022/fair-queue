-- Fixes: a window keeps the rules it opened with, subscription renewals reach the server,
-- and deleting an account leaves other apps on the same Supabase project alone.

-- ---------- a window's rules are fixed when it opens ----------
-- Copied from the service, so editing the service only affects the next window.
alter table public.windows
  add column mode text check (mode in ('lottery', 'weighted', 'fifo', 'seniority')),
  add column id_label text,
  add column senior_after int,
  add column senior_share int,
  add column senior_days int;
update public.windows w set mode = s.mode, id_label = s.id_label, senior_after = s.senior_after,
  senior_share = s.senior_share, senior_days = s.senior_days
from public.services s where s.id = w.service_id;
alter table public.windows
  alter column mode set not null, alter column senior_after set not null,
  alter column senior_share set not null, alter column senior_days set not null;

-- Opens a registration window with the service's current rules; the seed is committed now.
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
  insert into public.windows (service_id, seed, commit, closes_at, mode, id_label, senior_after, senior_share, senior_days)
    values (p_service, sd, private.sha(sd), p_closes_at,
            sv.mode, sv.id_label, sv.senior_after, sv.senior_share, sv.senior_days) returning id into w;
  insert into public.slots (window_id, starts_at) select w, t from unnest(p_slots) t on conflict do nothing;
  return w;
end $$;

-- One entry; returns false for a duplicate identifier or account. Every attempt is counted.
create or replace function public.register(p_window uuid, p_name text, p_identifier text) returns boolean
language plpgsql security definer set search_path = '' as $$
declare u uuid := private.uid(); w public.windows; ident text; wt int := 1; n int;
  per text; lo int := 0;
begin
  select * into w from public.windows where id = p_window;
  if w.id is null or w.drawn_at is not null or now() >= w.closes_at then raise exception 'window closed'; end if;
  if length(trim(coalesce(p_name, ''))) < 2 then raise exception 'invalid input'; end if;
  if w.id_label is not null then
    ident := upper(regexp_replace(coalesce(p_identifier, ''), '\s', '', 'g'));
    if length(ident) not between 3 and 40 then raise exception 'invalid input'; end if;
  else
    ident := u::text;
  end if;
  per := private.mac('person|' || w.service_id || '|' || ident);
  if w.mode = 'weighted' then
    -- one extra ticket per earlier window of this service the caller entered and did not win, max 5 tickets
    select 1 + least(4, count(*)) into wt from public.entries e join public.windows pw on pw.id = e.window_id
    where pw.service_id = w.service_id and pw.drawn_at is not null and e.user_id = u and e.slot_id is null and not e.cancelled;
  elsif w.mode = 'seniority' then
    if exists (select 1 from public.entries e join public.windows pw on pw.id = e.window_id
               join public.slots sl on sl.id = e.slot_id
               where pw.service_id = w.service_id and e.person = per and e.no_show
                 and sl.starts_at > now() - make_interval(days => private.no_show_days())) then
      raise exception 'no show penalty';
    end if;
    lo := private.losses(w.service_id, per, w.senior_days);
    wt := 1 + least(4, lo);
  end if;
  update public.windows set attempts = attempts + 1 where id = p_window;
  insert into public.entries (window_id, fingerprint, user_id, display_name, weight, person, losses)
    values (p_window, private.mac(p_window || '|' || ident), u, trim(p_name), wt, per, lo)
    on conflict do nothing;
  get diagnostics n = row_count;
  return n = 1;
end $$;

-- Closes the window, ranks entries and hands out the slots, by the window's own rules. Admin only.
create or replace function public.draw(p_window uuid) returns void
language plpgsql security definer set search_path = '' as $$
declare w public.windows; k int;
begin
  perform private.require_role(private.org_of_window(p_window), array['admin']);
  select * into w from public.windows where id = p_window for update;
  if w.drawn_at is not null then return; end if;
  if w.mode = 'seniority' then
    k := ceil((select count(*) from public.slots where window_id = p_window) * w.senior_share / 100.0);
    update public.entries e set priority = e.losses
    from (select fingerprint from public.entries
          where window_id = p_window and not cancelled and losses >= w.senior_after
          order by losses desc, private.score(w.seed, fingerprint, weight) collate "C", fingerprint collate "C"
          limit k) g
    where e.window_id = p_window and e.fingerprint = g.fingerprint;
  end if;
  update public.entries e set rank = r.rn
  from (select fingerprint, row_number() over (order by
          priority desc,
          case when w.mode = 'fifo' then null else private.score(w.seed, fingerprint, weight) end collate "C",
          case when w.mode = 'fifo' then created_at end,
          fingerprint collate "C") rn
        from public.entries where window_id = p_window and not cancelled) r
  where e.window_id = p_window and e.fingerprint = r.fingerprint;
  update public.windows set drawn_at = now(), closes_at = least(closes_at, now()) where id = p_window;
  perform private.reassign(p_window);
end $$;

-- Counter check: the code holds an active slot, and the identifier matches when the window uses one.
create or replace function public.check_counter(p_window uuid, p_code text, p_identifier text) returns json
language plpgsql stable security definer set search_path = '' as $$
declare r record; lbl text;
begin
  perform private.require_role(private.org_of_window(p_window), array['admin', 'staff']);
  select id_label into lbl from public.windows where id = p_window;
  select e.display_name, sl.starts_at into r from public.entries e join public.slots sl on sl.id = e.slot_id
  where e.window_id = p_window and not e.cancelled and private.code(e.fingerprint) = upper(trim(p_code))
    and (lbl is null or e.fingerprint = private.mac(p_window || '|' || upper(regexp_replace(coalesce(p_identifier, ''), '\s', '', 'g'))));
  if r is null then return json_build_object('ok', false); end if;
  return json_build_object('ok', true, 'name', r.display_name, 'slot', r.starts_at);
end $$;

-- Public board plus the caller's own entry, with the rules the window opened with.
create or replace function public.get_window(p_window uuid) returns json
language sql stable security definer set search_path = '' as $$
  select json_build_object(
    'id', w.id, 'org_name', o.name, 'org_slug', o.slug, 'service', s.name, 'branch', s.branch,
    'mode', w.mode, 'id_label', w.id_label, 'my_role', private.role_in(o.id),
    'senior_after', w.senior_after, 'senior_share', w.senior_share,
    'commit', w.commit, 'seed', case when w.drawn_at is not null then w.seed end,
    'closes_at', w.closes_at, 'open', w.drawn_at is null and now() < w.closes_at,
    'attempts', w.attempts,
    'accepted', (select count(*) from public.entries where window_id = w.id and not cancelled),
    'slots', (select count(*) from public.slots where window_id = w.id),
    'ranked', coalesce((
      select json_agg(json_build_object('fp', e.fingerprint, 'name', split_part(e.display_name, ' ', 1),
          'weight', e.weight, 'priority', e.priority, 'cancelled', e.cancelled, 'slot', sl.starts_at) order by e.rank)
      from public.entries e left join public.slots sl on sl.id = e.slot_id
      where e.window_id = w.id and e.rank is not null), '[]'),
    'my', (select json_build_object('rank', e.rank, 'cancelled', e.cancelled, 'weight', e.weight,
          'losses', e.losses, 'priority', e.priority,
          'slot', sl.starts_at, 'code', case when sl.id is not null and not e.cancelled then private.code(e.fingerprint) end)
      from public.entries e left join public.slots sl on sl.id = e.slot_id
      where e.window_id = w.id and e.user_id = auth.uid()))
  from public.windows w join public.services s on s.id = w.service_id
  join public.organizations o on o.id = s.org_id where w.id = p_window
$$;

-- Public page of an organization; each window also carries its own mode.
create or replace function public.get_org(p_slug text) returns json
language sql stable security definer set search_path = '' as $$
  select json_build_object(
    'id', o.id, 'slug', o.slug, 'name', o.name, 'description', o.description,
    'my_role', private.role_in(o.id), 'plan', private.plan_of(o.id), 'plan_until', o.plan_until,
    'services', coalesce((
      select json_agg(json_build_object(
        'id', s.id, 'name', s.name, 'branch', s.branch, 'description', s.description,
        'mode', s.mode, 'id_label', s.id_label,
        'senior_after', s.senior_after, 'senior_share', s.senior_share, 'senior_days', s.senior_days,
        'window', (select json_build_object(
            'id', w.id, 'closes_at', w.closes_at, 'drawn', w.drawn_at is not null, 'mode', w.mode,
            'slots', (select count(*) from public.slots where window_id = w.id),
            'accepted', (select count(*) from public.entries where window_id = w.id and not cancelled))
          from public.windows w where w.service_id = s.id order by w.created_at desc limit 1))
        order by s.branch, s.name)
      from public.services s where s.org_id = o.id), '[]'))
  from public.organizations o where o.slug = lower(trim(p_slug))
$$;

-- ---------- subscription renewals ----------
-- Purchases of an organization, for the verify-purchase edge function to ask the store about again.
create function public.org_purchases(p_org uuid) returns table (token text, product text)
language sql stable security definer set search_path = '' as $$
  select p.token, p.product from private.purchases p where p.org_id = p_org order by p.created_at desc
$$;

-- Days a lapsed plan's history is still kept: a renewal is only seen when an admin next opens the app.
create function private.lapse_days() returns int language sql immutable as $$ select 30 $$;

-- Plan whose retention applies: the paid plan until lapse_days after it ends, then the active one.
create function private.keep_plan(p_org uuid) returns text
language sql stable security definer set search_path = '' as $$
  select case when plan_until > now() - make_interval(days => private.lapse_days()) then plan
              else private.plan_of(id) end
  from public.organizations where id = p_org
$$;

-- Deletes drawn windows older than the plan keeps them. Returns how many were removed.
create or replace function private.cleanup() returns int
language plpgsql security definer set search_path = '' as $$
declare n int;
begin
  delete from public.windows pw using public.services ps
  where ps.id = pw.service_id and pw.drawn_at is not null
    and pw.closes_at < now() - make_interval(days => private.plan_limit(private.keep_plan(ps.org_id), 'keep_days'))
    and not exists (select 1 from public.slots sl where sl.window_id = pw.id and sl.starts_at > now());
  get diagnostics n = row_count;
  return n;
end $$;

-- ---------- account deletion ----------
-- True when a table of another app on this project has rows for the user (foreign key to auth.users).
create function private.used_elsewhere(p_user uuid) returns boolean
language plpgsql stable security definer set search_path = '' as $$
declare c record; found_row boolean;
begin
  for c in
    select k.conrelid::regclass as tbl, a.attname as col
    from pg_catalog.pg_constraint k
    join pg_catalog.pg_class t on t.oid = k.conrelid
    join pg_catalog.pg_attribute a on a.attrelid = k.conrelid and a.attnum = k.conkey[1]
    where k.contype = 'f' and k.confrelid = 'auth.users'::regclass
      and t.relnamespace <> 'auth'::regnamespace
      and k.conrelid not in ('public.members'::regclass, 'public.entries'::regclass)
  loop
    execute format('select exists (select 1 from %s where %I = $1)', c.tbl, c.col) into found_row using p_user;
    if found_row then return true; end if;
  end loop;
  return false;
end $$;

-- Deletes the caller's data in this app and organizations where they are the only admin.
-- The sign-in account goes too, unless another app on the same project still uses it.
create or replace function public.delete_my_account() returns void
language plpgsql security definer set search_path = '' as $$
declare u uuid := auth.uid();
begin
  if u is null then raise exception 'sign in required'; end if;
  delete from public.organizations o
  where exists (select 1 from public.members m where m.org_id = o.id and m.user_id = u and m.role = 'admin')
    and not exists (select 1 from public.members m where m.org_id = o.id and m.user_id <> u and m.role = 'admin');
  delete from public.entries where user_id = u;
  delete from public.members where user_id = u;
  if not private.used_elsewhere(u) then delete from auth.users where id = u; end if;
end $$;

-- ---------- grants: only the functions named here ----------
revoke all on function private.lapse_days, private.keep_plan, private.used_elsewhere from public, anon, authenticated;
revoke all on function public.org_purchases from public, anon, authenticated;
grant execute on function public.org_purchases to service_role;
