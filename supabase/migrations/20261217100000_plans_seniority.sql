-- Plans (free / fair / seniority) and the seniority mode: people who keep losing get a guaranteed slot.
-- Free: first come, first served. Fair: lottery + weighted lottery. Seniority: all modes, plus no-show penalty.

-- ---------- plans ----------
alter table public.organizations
  add column plan text not null default 'free' check (plan in ('free', 'fair', 'seniority')),
  add column plan_until timestamptz;            -- null = no expiry
-- Organizations created before plans existed keep the lottery they already use.
update public.organizations set plan = 'fair' where plan = 'free';

-- Store purchases verified by the verify-purchase edge function (audit trail, one row per token).
create table private.purchases (
  token text primary key,
  org_id uuid not null references public.organizations on delete cascade,
  product text not null,
  expires_at timestamptz not null,
  created_at timestamptz not null default now()
);

-- Active plan: falls back to free once a paid plan expires.
create function private.plan_of(p_org uuid) returns text
language sql stable security definer set search_path = '' as $$
  select case when plan_until is null or plan_until > now() then plan else 'free' end
  from public.organizations where id = p_org
$$;

-- Raises unless the organization's plan includes the allocation mode.
create function private.require_mode(p_org uuid, p_mode text) returns void
language plpgsql stable set search_path = '' as $$
declare p text := private.plan_of(p_org);
begin
  if not (p_mode = 'fifo'
       or (p_mode in ('lottery', 'weighted') and p in ('fair', 'seniority'))
       or (p_mode = 'seniority' and p = 'seniority')) then
    raise exception 'plan required';
  end if;
end $$;

-- Sets a plan after a verified store purchase. Only the server (service role) may call it.
create function public.set_org_plan(p_org uuid, p_plan text, p_until timestamptz, p_token text, p_product text)
returns void language plpgsql security definer set search_path = '' as $$
begin
  update public.organizations set plan = p_plan, plan_until = p_until where id = p_org;
  if p_token is not null then
    insert into private.purchases (token, org_id, product, expires_at) values (p_token, p_org, p_product, p_until)
      on conflict (token) do update set expires_at = excluded.expires_at;
  end if;
end $$;

-- ---------- seniority mode ----------
alter table public.services drop constraint services_mode_check;
alter table public.services
  add constraint services_mode_check check (mode in ('lottery', 'weighted', 'fifo', 'seniority')),
  add column senior_after int not null default 3 check (senior_after between 2 and 10),   -- losses before a guaranteed slot
  add column senior_share int not null default 50 check (senior_share between 10 and 100), -- max % of slots guaranteed
  add column senior_days int not null default 90 check (senior_days between 7 and 365);   -- losses older than this expire

alter table public.entries
  add column person text,                       -- hmac(service|identifier): links one person across windows
  add column losses int not null default 0,     -- consecutive recent losses when registering (seniority mode)
  add column priority int not null default 0,   -- = losses when given a guaranteed slot, else 0; public, for verification
  add column no_show boolean not null default false;

-- Consecutive losses of a person in a service since their last slot, cancellation or the expiry window.
create function private.losses(p_service uuid, p_person text, p_days int) returns int
language sql stable security definer set search_path = '' as $$
  select count(*)::int from public.entries e join public.windows w on w.id = e.window_id
  where w.service_id = p_service and e.person = p_person and w.drawn_at is not null
    and e.slot_id is null and not e.cancelled
    and w.drawn_at > now() - make_interval(days => p_days)
    and w.drawn_at > coalesce((
      select max(w2.drawn_at) from public.entries e2 join public.windows w2 on w2.id = e2.window_id
      where w2.service_id = p_service and e2.person = p_person and (e2.slot_id is not null or e2.cancelled)), '-infinity')
$$;

-- Days a person is blocked after missing a slot (seniority mode).
create function private.no_show_days() returns int language sql immutable as $$ select 14 $$;

-- ---------- functions that change ----------

drop function public.save_service(uuid, uuid, text, text, text, text, text);
-- Creates (p_id null) or updates a service; the mode must be in the organization's plan.
create function public.save_service(p_org uuid, p_id uuid, p_name text, p_branch text,
  p_description text, p_mode text, p_id_label text,
  p_senior_after int default 3, p_senior_share int default 50, p_senior_days int default 90) returns uuid
language plpgsql security definer set search_path = '' as $$
declare s uuid;
begin
  perform private.require_role(p_org, array['admin']);
  perform private.require_mode(p_org, p_mode);
  if p_mode = 'seniority' and nullif(trim(p_id_label), '') is null then raise exception 'id required'; end if;
  if p_id is null then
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

-- Opens a registration window; also checks the plan still covers the service's mode.
create or replace function public.open_window(p_service uuid, p_closes_at timestamptz, p_slots timestamptz[]) returns uuid
language plpgsql security definer set search_path = '' as $$
declare w uuid; sd text; sv public.services;
begin
  select * into sv from public.services where id = p_service;
  perform private.require_role(sv.org_id, array['admin']);
  perform private.require_mode(sv.org_id, sv.mode);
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

-- One entry; returns false for a duplicate identifier or account. Every attempt is counted.
create or replace function public.register(p_window uuid, p_name text, p_identifier text) returns boolean
language plpgsql security definer set search_path = '' as $$
declare u uuid := private.uid(); w public.windows; sv public.services; ident text; wt int := 1; n int;
  per text; lo int := 0;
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
  per := private.mac('person|' || sv.id || '|' || ident);
  if sv.mode = 'weighted' then
    -- one extra ticket per earlier window of this service the caller entered and did not win, max 5 tickets
    select 1 + least(4, count(*)) into wt from public.entries e join public.windows pw on pw.id = e.window_id
    where pw.service_id = sv.id and pw.drawn_at is not null and e.user_id = u and e.slot_id is null and not e.cancelled;
  elsif sv.mode = 'seniority' then
    if exists (select 1 from public.entries e join public.windows pw on pw.id = e.window_id
               join public.slots sl on sl.id = e.slot_id
               where pw.service_id = sv.id and e.person = per and e.no_show
                 and sl.starts_at > now() - make_interval(days => private.no_show_days())) then
      raise exception 'no show penalty';
    end if;
    lo := private.losses(sv.id, per, sv.senior_days);
    wt := 1 + least(4, lo);
  end if;
  update public.windows set attempts = attempts + 1 where id = p_window;
  insert into public.entries (window_id, fingerprint, user_id, display_name, weight, person, losses)
    values (p_window, private.mac(p_window || '|' || ident), u, trim(p_name), wt, per, lo)
    on conflict do nothing;
  get diagnostics n = row_count;
  return n = 1;
end $$;

-- Closes the window, ranks entries and hands out the slots. Admin only.
-- Seniority: up to senior_share% of slots go first to people with at least senior_after losses
-- (most losses first, ties by lottery score); everyone else follows in lottery order.
create or replace function public.draw(p_window uuid) returns void
language plpgsql security definer set search_path = '' as $$
declare w public.windows; sv public.services; k int;
begin
  perform private.require_role(private.org_of_window(p_window), array['admin']);
  select * into w from public.windows where id = p_window for update;
  if w.drawn_at is not null then return; end if;
  select * into sv from public.services where id = w.service_id;
  if sv.mode = 'seniority' then
    k := ceil((select count(*) from public.slots where window_id = p_window) * sv.senior_share / 100.0);
    update public.entries e set priority = e.losses
    from (select fingerprint from public.entries
          where window_id = p_window and not cancelled and losses >= sv.senior_after
          order by losses desc, private.score(w.seed, fingerprint, weight) collate "C", fingerprint collate "C"
          limit k) g
    where e.window_id = p_window and e.fingerprint = g.fingerprint;
  end if;
  update public.entries e set rank = r.rn
  from (select fingerprint, row_number() over (order by
          priority desc,
          case when sv.mode = 'fifo' then null else private.score(w.seed, fingerprint, weight) end collate "C",
          case when sv.mode = 'fifo' then created_at end,
          fingerprint collate "C") rn
        from public.entries where window_id = p_window and not cancelled) r
  where e.window_id = p_window and e.fingerprint = r.fingerprint;
  update public.windows set drawn_at = now(), closes_at = least(closes_at, now()) where id = p_window;
  perform private.reassign(p_window);
end $$;

-- Staff mark that the holder of a slot did not come (seniority mode blocks them for a while).
create function public.mark_no_show(p_window uuid, p_code text) returns boolean
language plpgsql security definer set search_path = '' as $$
declare n int;
begin
  perform private.require_role(private.org_of_window(p_window), array['admin', 'staff']);
  update public.entries set no_show = true
    where window_id = p_window and slot_id is not null and not cancelled and private.code(fingerprint) = upper(trim(p_code));
  get diagnostics n = row_count;
  return n = 1;
end $$;

-- Public page of an organization, now with its plan and the seniority settings.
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
            'id', w.id, 'closes_at', w.closes_at, 'drawn', w.drawn_at is not null,
            'slots', (select count(*) from public.slots where window_id = w.id),
            'accepted', (select count(*) from public.entries where window_id = w.id and not cancelled))
          from public.windows w where w.service_id = s.id order by w.created_at desc limit 1))
        order by s.branch, s.name)
      from public.services s where s.org_id = o.id), '[]'))
  from public.organizations o where o.slug = lower(trim(p_slug))
$$;

-- Organizations the caller belongs to, with their plan.
create or replace function public.my_orgs() returns json
language sql stable security definer set search_path = '' as $$
  select coalesce(json_agg(json_build_object('id', o.id, 'slug', o.slug, 'name', o.name, 'role', m.role,
      'plan', private.plan_of(o.id)) order by o.name), '[]')
  from public.members m join public.organizations o on o.id = m.org_id where m.user_id = auth.uid()
$$;

-- Public board plus the caller's own entry; priority is public so the draw stays verifiable.
create or replace function public.get_window(p_window uuid) returns json
language sql stable security definer set search_path = '' as $$
  select json_build_object(
    'id', w.id, 'org_name', o.name, 'org_slug', o.slug, 'service', s.name, 'branch', s.branch,
    'mode', s.mode, 'id_label', s.id_label, 'my_role', private.role_in(o.id),
    'senior_after', s.senior_after, 'senior_share', s.senior_share,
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

-- ---------- access (only this app's functions) ----------
revoke all on function public.save_service, public.mark_no_show, public.set_org_plan from public, anon, authenticated;
grant execute on function public.save_service, public.mark_no_show to authenticated;
grant execute on function public.set_org_plan to service_role;
