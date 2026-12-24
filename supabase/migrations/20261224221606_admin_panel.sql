-- The admin panel (the website at /admin). It signs in like any user, and
-- only the functions below give it more. Each one first checks that the
-- caller is in `admins`, so a changed page gets nothing.
--
-- Nothing here shows a diary, a basket, a pantry or a private recipe.

-- Who may use the panel. Filled by hand in the SQL editor:
--   insert into public.admins (user_id)
--   select id from auth.users where email = '...';
create table public.admins (
  user_id uuid primary key references auth.users (id) on delete cascade,
  created_at timestamptz not null default now()
);

-- No policies on purpose: the app and the page can't read or change it.
alter table public.admins enable row level security;
revoke all on public.admins from anon, authenticated;

create function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.admins where user_id = (select auth.uid())
  );
$$;

create function public.require_admin()
returns void
language plpgsql
set search_path = ''
as $$
begin
  if not public.is_admin() then
    raise exception 'not_admin' using errcode = 'insufficient_privilege';
  end if;
end;
$$;

-- When we read it. Older apps don't send or see these columns.
alter table public.recipe_feedback add column handled_at timestamptz;
alter table public.ingredient_requests add column handled_at timestamptz;

create function public.admin_overview()
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  today constant date := (now() at time zone 'Asia/Baku')::date;
begin
  perform public.require_admin();

  return jsonb_build_object(
    'users', (select count(*) from auth.users),
    'new_users', (
      select count(*) from auth.users
      where created_at > now() - interval '7 days'
    ),
    'ai_today', (
      select coalesce(sum(count), 0) from public.usage_counters
      where day = today
    ),
    'recipes', (select count(*) from public.recipes),
    'ingredients', (select count(*) from public.ingredients),
    'reports', (select count(*) from public.open_reports),
    'feedback', (
      select count(*) from public.recipe_feedback where handled_at is null
    ),
    'requests', (
      select count(*) from public.ingredient_requests where handled_at is null
    )
  );
end;
$$;

-- What waits for a decision. A recipe's text and photo are given only while
-- its author still shares it.
create function public.admin_reports()
returns table (
  author_id uuid,
  handle text,
  recipe_id text,
  title text,
  steps jsonb,
  photo text,
  people bigint,
  reasons text[],
  notes text[],
  hidden_because text
)
language plpgsql
stable
security definer
set search_path = ''
as $$
#variable_conflict use_column
begin
  perform public.require_admin();

  return query
  select
    r.author_id, r.handle, r.recipe_id,
    case when r.recipe_id = '' or o.id is not null then r.title end,
    case
      when r.recipe_id = '' then to_jsonb(p.bio)
      else jsonb_path_query_array(o.steps, '$[*].text')
    end,
    case when r.recipe_id = '' or o.id is not null then r.photo end,
    r.people, r.reasons, r.notes, r.hidden_because
  from public.open_reports r
  join public.profiles p on p.id = r.author_id
  left join public.own_recipes o
    on o.user_id = r.author_id
    and o.id = r.recipe_id
    and o.visibility <> 'private'
  order by r.people desc, r.first_at
  limit 100;
end;
$$;

create function public.admin_close_reports(
  p_author_id uuid, p_recipe_id text, p_stays boolean
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  perform public.require_admin();
  perform public.close_reports(p_author_id, p_recipe_id, p_stays);
end;
$$;

-- The photos of reported things, and only those. `open_reports` names them
-- as <bucket>/<user id>/<file>.
create function public.admin_can_see_photo(p_bucket text, p_name text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select public.is_admin() and exists (
    select 1
    from public.open_reports r
    left join public.own_recipes o
      on o.user_id = r.author_id and o.id = r.recipe_id
    where r.photo = p_bucket || '/' || p_name
      and (r.recipe_id = '' or o.visibility <> 'private')
  );
$$;

create policy "Admins see reported photos"
  on storage.objects for select to authenticated
  using (
    bucket_id in ('recipe-photos', 'avatars')
    and public.admin_can_see_photo(bucket_id, name)
  );

-- The newest 200, the unread first.
create function public.admin_feedback()
returns table (
  id bigint,
  recipe_id text,
  title text,
  kind text,
  note text,
  language_code text,
  created_at timestamptz,
  is_handled boolean
)
language plpgsql
stable
security definer
set search_path = ''
as $$
#variable_conflict use_column
begin
  perform public.require_admin();

  return query
  select
    f.id, f.recipe_id, r.title ->> 'az', f.kind, f.note, f.language_code,
    f.created_at, f.handled_at is not null
  from public.recipe_feedback f
  left join public.recipes r on r.id = f.recipe_id
  order by f.handled_at is not null, f.created_at desc
  limit 200;
end;
$$;

create function public.admin_requests()
returns table (
  id bigint,
  name text,
  language_code text,
  created_at timestamptz,
  is_handled boolean
)
language plpgsql
stable
security definer
set search_path = ''
as $$
#variable_conflict use_column
begin
  perform public.require_admin();

  return query
  select
    q.id, q.name, q.language_code, q.created_at, q.handled_at is not null
  from public.ingredient_requests q
  order by q.handled_at is not null, q.created_at desc
  limit 200;
end;
$$;

create function public.admin_mark_read(p_list text, p_id bigint)
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  perform public.require_admin();

  if p_list = 'feedback' then
    update public.recipe_feedback set handled_at = now() where id = p_id;
  elsif p_list = 'requests' then
    update public.ingredient_requests set handled_at = now() where id = p_id;
  else
    raise exception 'unknown_list';
  end if;
end;
$$;

create function public.admin_set_flag(
  p_key text, p_enabled boolean, p_plan_required text
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  perform public.require_admin();

  update public.feature_flags
  set enabled = p_enabled, plan_required = p_plan_required
  where key = p_key;

  if not found then
    raise exception 'unknown_flag';
  end if;
end;
$$;

revoke all on function
  public.is_admin(),
  public.require_admin(),
  public.admin_overview(),
  public.admin_reports(),
  public.admin_close_reports(uuid, text, boolean),
  public.admin_can_see_photo(text, text),
  public.admin_feedback(),
  public.admin_requests(),
  public.admin_mark_read(text, bigint),
  public.admin_set_flag(text, boolean, text)
from public, anon, authenticated;

-- For signed-in users. The security advisor warns about each of these: that
-- is on purpose, because every one checks who is asking.
grant execute on function
  public.is_admin(),
  public.admin_overview(),
  public.admin_reports(),
  public.admin_close_reports(uuid, text, boolean),
  public.admin_can_see_photo(text, text),
  public.admin_feedback(),
  public.admin_requests(),
  public.admin_mark_read(text, bigint),
  public.admin_set_flag(text, boolean, text)
to authenticated;
