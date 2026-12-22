-- Fair queue platform: any organization runs appointment windows for its customers.
-- Tables are closed to clients (RLS on, no policies); the app only calls the functions below.

create extension if not exists pgcrypto with schema extensions;
create schema if not exists private;

-- Server secret for HMAC fingerprints and appointment codes; never leaves the database.
create table private.config (key text primary key, value text not null);
insert into private.config values ('hmac_secret', encode(extensions.gen_random_bytes(32), 'hex'))
  on conflict do nothing;

create table public.organizations (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique check (slug ~ '^[a-z0-9-]{3,30}$'),   -- share code customers type
  name text not null check (length(name) between 2 and 80),
  description text not null default '',
  created_at timestamptz not null default now()
);

create table public.members (
  org_id uuid not null references public.organizations on delete cascade,
  user_id uuid not null references auth.users on delete cascade,
  role text not null check (role in ('admin', 'staff')),
  primary key (org_id, user_id)
);

create table public.services (
  id uuid primary key default gen_random_uuid(),
  org_id uuid not null references public.organizations on delete cascade,
  name text not null check (length(name) between 2 and 80),
  branch text not null default '',
  description text not null default '',
  mode text not null default 'lottery' check (mode in ('lottery', 'weighted', 'fifo')),
  id_label text,                        -- e.g. 'رقم الهوية'; null = one entry per account
  created_at timestamptz not null default now()
);

create table public.windows (
  id uuid primary key default gen_random_uuid(),
  service_id uuid not null references public.services on delete cascade,
  seed text not null,                   -- secret until the draw
  commit text not null,                 -- sha256(seed), public from the start
  closes_at timestamptz not null,
  attempts int not null default 0,
  drawn_at timestamptz,
  created_at timestamptz not null default now()
);

create table public.slots (
  id uuid primary key default gen_random_uuid(),
  window_id uuid not null references public.windows on delete cascade,
  starts_at timestamptz not null,
  unique (window_id, starts_at)
);

create table public.entries (
  window_id uuid not null references public.windows on delete cascade,
  fingerprint text not null,            -- hmac(window|identifier), never the raw identifier
  user_id uuid not null references auth.users on delete cascade,
  display_name text not null,
  weight int not null default 1,        -- lottery tickets; >1 only in weighted mode
  created_at timestamptz not null default now(),
  rank int,
  cancelled boolean not null default false,
  slot_id uuid references public.slots,
  primary key (window_id, fingerprint), -- one entry per identifier
  unique (window_id, user_id)           -- and one per account
);

alter table public.organizations enable row level security;
alter table public.members enable row level security;
alter table public.services enable row level security;
alter table public.windows enable row level security;
alter table public.slots enable row level security;
alter table public.entries enable row level security;

-- ---------- helpers ----------

-- sha256 of text as hex, matching sha256Hex in lib/lottery.dart.
create function private.sha(t text) returns text language sql immutable as
  $$ select encode(extensions.digest(t, 'sha256'), 'hex') $$;

-- HMAC with the server secret, as hex.
create function private.mac(t text) returns text
language sql stable security definer set search_path = '' as $$
  select encode(extensions.hmac(t, (select value from private.config where key = 'hmac_secret'), 'sha256'), 'hex')
$$;

-- Appointment code: secret-derived, so it cannot be computed from the public board.
create function private.code(fp text) returns text language sql stable as
  $$ select upper(substr(private.mac('code|' || fp), 1, 10)) $$;

-- Raises unless the caller is signed in.
create function private.uid() returns uuid language plpgsql stable set search_path = '' as $$
begin
  if auth.uid() is null then raise exception 'sign in required'; end if;
  return auth.uid();
end $$;

-- Caller's role in an organization, or null.
create function private.role_in(p_org uuid) returns text
language sql stable security definer set search_path = '' as $$
  select role from public.members where org_id = p_org and user_id = auth.uid()
$$;

-- Raises unless the caller holds one of the roles.
create function private.require_role(p_org uuid, p_roles text[]) returns void
language plpgsql stable set search_path = '' as $$
begin
  if private.role_in(p_org) is null or not (private.role_in(p_org) = any (p_roles)) then
    raise exception 'not allowed';
  end if;
end $$;

-- Organization that owns a window.
create function private.org_of_window(p_window uuid) returns uuid
language sql stable security definer set search_path = '' as $$
  select s.org_id from public.windows w join public.services s on s.id = w.service_id where w.id = p_window
$$;

-- Lottery score: the smallest of the entry's ticket hashes. Recomputed the same way in the app.
create function private.score(p_seed text, p_fp text, p_weight int) returns text language sql immutable as $$
  select min(private.sha(p_seed || '|' || p_fp || '|' || i) collate "C") from generate_series(0, p_weight - 1) i
$$;

-- Gives every free slot, earliest first, to the next ranked entry without one. Called inside one transaction.
create function private.reassign(p_window uuid) returns void
language plpgsql security definer set search_path = '' as $$
declare s record; fp text;
begin
  for s in
    select sl.id from public.slots sl
    where sl.window_id = p_window
      and not exists (select 1 from public.entries e where e.slot_id = sl.id and not e.cancelled)
    order by sl.starts_at
  loop
    select e.fingerprint into fp from public.entries e
    where e.window_id = p_window and e.rank is not null and not e.cancelled and e.slot_id is null
    order by e.rank limit 1 for update;
    exit when fp is null;
    update public.entries set slot_id = s.id where window_id = p_window and fingerprint = fp;
    fp := null;
  end loop;
end $$;

-- ---------- organizations ----------

-- Creates an organization; the caller becomes its admin.
create function public.create_org(p_slug text, p_name text, p_description text) returns uuid
language plpgsql security definer set search_path = '' as $$
declare o uuid;
begin
  insert into public.organizations (slug, name, description)
    values (lower(trim(p_slug)), trim(p_name), coalesce(trim(p_description), '')) returning id into o;
  insert into public.members values (o, private.uid(), 'admin');
  return o;
end $$;

-- Adds or changes a member by email. The person must have signed in to the app once.
create function public.add_member(p_org uuid, p_email text, p_role text) returns void
language plpgsql security definer set search_path = '' as $$
declare u uuid;
begin
  perform private.require_role(p_org, array['admin']);
  select id into u from auth.users where lower(email) = lower(trim(p_email));
  if u is null then raise exception 'user not found'; end if;
  insert into public.members values (p_org, u, p_role)
    on conflict (org_id, user_id) do update set role = excluded.role;
end $$;

-- Organizations the caller belongs to.
create function public.my_orgs() returns json
language sql stable security definer set search_path = '' as $$
  select coalesce(json_agg(json_build_object('id', o.id, 'slug', o.slug, 'name', o.name, 'role', m.role) order by o.name), '[]')
  from public.members m join public.organizations o on o.id = m.org_id where m.user_id = auth.uid()
$$;

-- Public page of an organization: services and the latest window of each.
create function public.get_org(p_slug text) returns json
language sql stable security definer set search_path = '' as $$
  select json_build_object(
    'id', o.id, 'slug', o.slug, 'name', o.name, 'description', o.description,
    'my_role', private.role_in(o.id),
    'services', coalesce((
      select json_agg(json_build_object(
        'id', s.id, 'name', s.name, 'branch', s.branch, 'description', s.description,
        'mode', s.mode, 'id_label', s.id_label,
        'window', (select json_build_object(
            'id', w.id, 'closes_at', w.closes_at, 'drawn', w.drawn_at is not null,
            'slots', (select count(*) from public.slots where window_id = w.id),
            'accepted', (select count(*) from public.entries where window_id = w.id and not cancelled))
          from public.windows w where w.service_id = s.id order by w.created_at desc limit 1))
        order by s.branch, s.name)
      from public.services s where s.org_id = o.id), '[]'))
  from public.organizations o where o.slug = lower(trim(p_slug))
$$;

-- Creates (p_id null) or updates a service.
create function public.save_service(p_org uuid, p_id uuid, p_name text, p_branch text,
  p_description text, p_mode text, p_id_label text) returns uuid
language plpgsql security definer set search_path = '' as $$
declare s uuid;
begin
  perform private.require_role(p_org, array['admin']);
  if p_id is null then
    insert into public.services (org_id, name, branch, description, mode, id_label)
      values (p_org, trim(p_name), coalesce(trim(p_branch), ''), coalesce(trim(p_description), ''),
              p_mode, nullif(trim(p_id_label), ''))
      returning id into s;
  else
    update public.services set name = trim(p_name), branch = coalesce(trim(p_branch), ''),
      description = coalesce(trim(p_description), ''), mode = p_mode, id_label = nullif(trim(p_id_label), '')
      where id = p_id and org_id = p_org returning id into s;
  end if;
  return s;
end $$;

-- Opens a registration window with its appointment times; the seed is committed now.
create function public.open_window(p_service uuid, p_closes_at timestamptz, p_slots timestamptz[]) returns uuid
language plpgsql security definer set search_path = '' as $$
declare w uuid; sd text;
begin
  perform private.require_role((select org_id from public.services where id = p_service), array['admin']);
  if coalesce(array_length(p_slots, 1), 0) not between 1 and 1000 then raise exception 'invalid input'; end if;
  if p_closes_at <= now() then raise exception 'invalid input'; end if;
  if exists (select 1 from public.windows where service_id = p_service and drawn_at is null) then
    raise exception 'window already open';
  end if;
  sd := encode(extensions.gen_random_bytes(32), 'hex');
  insert into public.windows (service_id, seed, commit, closes_at)
    values (p_service, sd, private.sha(sd), p_closes_at) returning id into w;
  insert into public.slots (window_id, starts_at) select w, t from unnest(p_slots) t on conflict do nothing;
  return w;
end $$;

-- ---------- windows ----------

-- Public board plus the caller's own entry (with its code once it holds a slot).
create function public.get_window(p_window uuid) returns json
language sql stable security definer set search_path = '' as $$
  select json_build_object(
    'id', w.id, 'org_name', o.name, 'org_slug', o.slug, 'service', s.name, 'branch', s.branch,
    'mode', s.mode, 'id_label', s.id_label, 'my_role', private.role_in(o.id),
    'commit', w.commit, 'seed', case when w.drawn_at is not null then w.seed end,
    'closes_at', w.closes_at, 'open', w.drawn_at is null and now() < w.closes_at,
    'attempts', w.attempts,
    'accepted', (select count(*) from public.entries where window_id = w.id and not cancelled),
    'slots', (select count(*) from public.slots where window_id = w.id),
    'ranked', coalesce((
      select json_agg(json_build_object('fp', e.fingerprint, 'name', split_part(e.display_name, ' ', 1),
          'weight', e.weight, 'cancelled', e.cancelled, 'slot', sl.starts_at) order by e.rank)
      from public.entries e left join public.slots sl on sl.id = e.slot_id
      where e.window_id = w.id and e.rank is not null), '[]'),
    'my', (select json_build_object('rank', e.rank, 'cancelled', e.cancelled, 'weight', e.weight,
          'slot', sl.starts_at, 'code', case when sl.id is not null and not e.cancelled then private.code(e.fingerprint) end)
      from public.entries e left join public.slots sl on sl.id = e.slot_id
      where e.window_id = w.id and e.user_id = auth.uid()))
  from public.windows w join public.services s on s.id = w.service_id
  join public.organizations o on o.id = s.org_id where w.id = p_window
$$;

-- One entry; returns false for a duplicate identifier or account. Every attempt is counted.
create function public.register(p_window uuid, p_name text, p_identifier text) returns boolean
language plpgsql security definer set search_path = '' as $$
declare u uuid := private.uid(); w public.windows; sv public.services; ident text; wt int := 1; n int;
begin
  select * into w from public.windows where id = p_window;
  select * into sv from public.services where id = w.service_id;
  if w.id is null or w.drawn_at is not null or now() >= w.closes_at then raise exception 'window closed'; end if;
  if length(trim(coalesce(p_name, ''))) < 2 then raise exception 'invalid input'; end if;
  if sv.id_label is not null then
    ident := upper(regexp_replace(coalesce(p_identifier, ''), '\s', '', 'g'));
    if length(ident) not between 3 and 40 then raise exception 'invalid input'; end if;
  else
    ident := u::text;
  end if;
  if sv.mode = 'weighted' then
    -- one extra ticket per earlier window of this service the caller entered and did not win, max 5 tickets
    select 1 + least(4, count(*)) into wt from public.entries e join public.windows pw on pw.id = e.window_id
    where pw.service_id = sv.id and pw.drawn_at is not null and e.user_id = u and e.slot_id is null and not e.cancelled;
  end if;
  update public.windows set attempts = attempts + 1 where id = p_window;
  insert into public.entries (window_id, fingerprint, user_id, display_name, weight)
    values (p_window, private.mac(p_window || '|' || ident), u, trim(p_name), wt)
    on conflict do nothing;
  get diagnostics n = row_count;
  return n = 1;
end $$;

-- Closes the window, ranks entries and hands out the slots. Admin only.
create function public.draw(p_window uuid) returns void
language plpgsql security definer set search_path = '' as $$
declare w public.windows; m text;
begin
  perform private.require_role(private.org_of_window(p_window), array['admin']);
  select * into w from public.windows where id = p_window for update;
  if w.drawn_at is not null then return; end if;
  select mode into m from public.services where id = w.service_id;
  update public.entries e set rank = r.rn
  from (select fingerprint, row_number() over (order by
          case when m = 'fifo' then null else private.score(w.seed, fingerprint, weight) end collate "C",
          case when m = 'fifo' then created_at end,
          fingerprint collate "C") rn
        from public.entries where window_id = p_window and not cancelled) r
  where e.window_id = p_window and e.fingerprint = r.fingerprint;
  update public.windows set drawn_at = now(), closes_at = least(closes_at, now()) where id = p_window;
  perform private.reassign(p_window);
end $$;

-- Cancels an entry and passes its slot on, in one transaction.
create function private.cancel(p_window uuid, p_fp text) returns void
language plpgsql security definer set search_path = '' as $$
begin
  update public.entries set cancelled = true, slot_id = null
    where window_id = p_window and fingerprint = p_fp and not cancelled;
  perform private.reassign(p_window);
end $$;

-- Customer cancels their own entry.
create function public.cancel_mine(p_window uuid) returns void
language sql security definer set search_path = '' as $$
  select private.cancel(p_window, (select fingerprint from public.entries where window_id = p_window and user_id = private.uid()))
$$;

-- Admin or staff cancels any entry (e.g. no-show).
create function public.cancel_entry(p_window uuid, p_fp text) returns void
language plpgsql security definer set search_path = '' as $$
begin
  perform private.require_role(private.org_of_window(p_window), array['admin', 'staff']);
  perform private.cancel(p_window, p_fp);
end $$;

-- Counter check: the code holds an active slot, and the identifier matches when the service uses one.
create function public.check_counter(p_window uuid, p_code text, p_identifier text) returns json
language plpgsql stable security definer set search_path = '' as $$
declare r record; lbl text;
begin
  perform private.require_role(private.org_of_window(p_window), array['admin', 'staff']);
  select s.id_label into lbl from public.windows w join public.services s on s.id = w.service_id where w.id = p_window;
  select e.display_name, sl.starts_at into r from public.entries e join public.slots sl on sl.id = e.slot_id
  where e.window_id = p_window and not e.cancelled and private.code(e.fingerprint) = upper(trim(p_code))
    and (lbl is null or e.fingerprint = private.mac(p_window || '|' || upper(regexp_replace(coalesce(p_identifier, ''), '\s', '', 'g'))));
  if r is null then return json_build_object('ok', false); end if;
  return json_build_object('ok', true, 'name', r.display_name, 'slot', r.starts_at);
end $$;

-- The caller's entries across all organizations, newest first.
create function public.my_entries() returns json
language sql stable security definer set search_path = '' as $$
  select coalesce(json_agg(json_build_object(
      'window_id', w.id, 'org_name', o.name, 'service', s.name, 'closes_at', w.closes_at,
      'drawn', w.drawn_at is not null, 'rank', e.rank, 'cancelled', e.cancelled, 'slot', sl.starts_at)
    order by w.created_at desc), '[]')
  from public.entries e join public.windows w on w.id = e.window_id
  join public.services s on s.id = w.service_id join public.organizations o on o.id = s.org_id
  left join public.slots sl on sl.id = e.slot_id
  where e.user_id = auth.uid()
$$;

-- ---------- access ----------
-- Only this app's functions: the project may host other apps' functions in public.
revoke all on function public.get_org, public.get_window, public.create_org, public.add_member,
  public.my_orgs, public.save_service, public.open_window, public.register, public.draw,
  public.cancel_mine, public.cancel_entry, public.check_counter, public.my_entries
  from public, anon, authenticated;
revoke all on schema private from public, anon, authenticated;
grant execute on function public.get_org, public.get_window to anon, authenticated;
grant execute on function public.create_org, public.add_member, public.my_orgs, public.save_service,
  public.open_window, public.register, public.draw, public.cancel_mine, public.cancel_entry,
  public.check_counter, public.my_entries to authenticated;
