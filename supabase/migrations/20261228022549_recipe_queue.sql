-- New recipes wait here until the admin approves the recipe and then its
-- photo. Nothing here is part of the catalog: the app and the search can't
-- see it.
--
-- payload: {
--   recipe: a recipe as in assets/seed/recipes.json,
--   new_ingredients: [ingredients the catalog lacks, with `allergens`],
--   photo: {url, author, license, source_url, ai_edited},
--   source: {name, url, license},
--   optional_ingredients: [ids the dish can be cooked without]
-- }
create table public.recipe_queue (
  id text primary key check (id ~ '^[a-z0-9-]+$'),
  payload jsonb not null check (jsonb_typeof(payload -> 'recipe') = 'object'),
  recipe_status text not null default 'pending'
    check (recipe_status in ('pending', 'redo', 'rejected', 'approved')),
  photo_status text not null default 'pending'
    check (photo_status in ('pending', 'redo', 'rejected', 'approved')),
  note text not null default '' check (char_length(note) <= 1000),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  -- The recipe first, then the photo.
  check (photo_status <> 'approved' or recipe_status = 'approved')
);

-- No policies on purpose: only the functions below, for the admin.
alter table public.recipe_queue enable row level security;
revoke all on public.recipe_queue from anon, authenticated;

create function public.queue_list(p jsonb)
returns jsonb
language sql
immutable
set search_path = ''
as $$
  select case when jsonb_typeof(p) = 'array' then p else '[]'::jsonb end;
$$;

create function public.queue_positive(p jsonb)
returns boolean
language sql
immutable
set search_path = ''
as $$
  select coalesce(
    case when jsonb_typeof(p) = 'number' then (p #>> '{}')::numeric > 0 end,
    false
  );
$$;

create function public.queue_text(p jsonb)
returns boolean
language sql
immutable
set search_path = ''
as $$
  select coalesce(public.is_localized_text(p), false);
$$;

create function public.queue_allergens(p jsonb)
returns boolean
language sql
immutable
set search_path = ''
as $$
  select jsonb_typeof(p) is not distinct from 'array' and not exists (
    select 1 from jsonb_array_elements_text(public.queue_list(p)) as a (code)
    where code not in (
      'gluten', 'milk', 'eggs', 'fish', 'crustaceans', 'molluscs', 'peanuts',
      'tree_nuts', 'soy', 'sesame', 'celery', 'mustard', 'sulphites', 'lupin'
    )
  );
$$;

-- What stops the recipe from being approved, or null.
create function public.queue_recipe_problem(p jsonb)
returns text
language plpgsql
stable
set search_path = ''
as $$
declare
  r constant jsonb := p -> 'recipe';
  fresh constant jsonb := public.queue_list(p -> 'new_ingredients');
begin
  if not public.queue_text(r -> 'title') then return 'title'; end if;
  if not exists (
    select 1 from public.kitchens where id = r ->> 'kitchen_id'
  ) then return 'kitchen'; end if;
  if not public.queue_positive(r -> 'time_minutes')
    or not public.queue_positive(r -> 'servings')
    or coalesce(r ->> 'difficulty', '') not in ('easy', 'medium', 'hard')
  then return 'details'; end if;

  if jsonb_array_length(public.queue_list(r -> 'ingredients')) = 0
    or exists (
      select 1 from jsonb_array_elements(r -> 'ingredients') as l (line)
      where not public.queue_positive(line -> 'amount')
        or (
          not exists (
            select 1 from public.ingredients
            where id = line ->> 'ingredient_id'
          )
          and not exists (
            select 1 from jsonb_array_elements(fresh) as n (item)
            where item ->> 'id' = line ->> 'ingredient_id'
          )
        )
    )
    or exists (
      select 1 from jsonb_array_elements(r -> 'ingredients') as l (line)
      group by line ->> 'ingredient_id' having count(*) > 1
    )
  then return 'ingredients'; end if;

  -- A new ingredient that nobody has checked is never taken as safe.
  if exists (
    select 1 from jsonb_array_elements(fresh) as n (item)
    where not public.queue_text(item -> 'name')
      or not public.queue_allergens(item -> 'allergens')
      or not public.queue_allergens(coalesce(item -> 'may_contain', '[]'))
  ) then return 'new_ingredients'; end if;

  if jsonb_array_length(public.queue_list(r -> 'steps')) = 0
    or exists (
      select 1 from jsonb_array_elements(r -> 'steps') as s (step)
      where not public.queue_text(step -> 'tag')
        or not public.queue_text(step -> 'title')
        or not public.queue_text(step -> 'text')
    )
  then return 'steps'; end if;

  if coalesce(p #>> '{source,name}', '') = ''
    or coalesce(p #>> '{source,url}', '') !~ '^https://'
  then return 'source'; end if;

  return null;
end;
$$;

create function public.queue_photo_problem(p jsonb)
returns text
language sql
immutable
set search_path = ''
as $$
  select case
    when coalesce(p #>> '{photo,url}', '') !~ '^https://' then 'photo'
    when coalesce(p #>> '{photo,author}', '') = '' then 'author'
    when coalesce(p #>> '{photo,license}', '') = '' then 'license'
    when coalesce(p #>> '{photo,source_url}', '') !~ '^https://' then 'link'
  end;
$$;

-- How many ingredients of the recipe have uncertain or unknown allergens.
create function public.queue_doubts(p jsonb)
returns integer
language sql
stable
set search_path = ''
as $$
  with food as (
    select id, to_jsonb(allergens) as allergens,
      to_jsonb(may_contain) as may_contain
    from public.ingredients
    union all
    select item ->> 'id', item -> 'allergens', item -> 'may_contain'
    from jsonb_array_elements(public.queue_list(p -> 'new_ingredients'))
      as n (item)
  )
  select count(*)::integer
  from jsonb_array_elements(public.queue_list(p #> '{recipe,ingredients}'))
    as l (line)
  left join food on food.id = line ->> 'ingredient_id'
  where jsonb_typeof(food.allergens) is distinct from 'array'
    or jsonb_array_length(public.queue_list(food.may_contain)) > 0;
$$;

-- One of four lists: waiting, redo, rejected or approved.
create function public.admin_queue(p_list text default 'waiting')
returns table (
  id text, title text, photo text,
  recipe_status text, photo_status text, doubts integer
)
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  perform public.require_admin();

  return query
  select q.id, q.payload #>> '{recipe,title,az}', q.payload #>> '{photo,url}',
    q.recipe_status, q.photo_status, public.queue_doubts(q.payload)
  from public.recipe_queue q
  where p_list = case
    when 'rejected' in (q.recipe_status, q.photo_status) then 'rejected'
    when 'redo' in (q.recipe_status, q.photo_status) then 'redo'
    when q.photo_status = 'approved' then 'approved'
    else 'waiting'
  end
  order by q.created_at, q.id
  limit 200;
end;
$$;

create function public.admin_queue_item(p_id text)
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  perform public.require_admin();

  return (
    select to_jsonb(q) || jsonb_build_object(
      'recipe_problem', public.queue_recipe_problem(q.payload),
      'photo_problem', public.queue_photo_problem(q.payload)
    )
    from public.recipe_queue q where q.id = p_id
  );
end;
$$;

create function public.admin_queue_save(p_id text, p_payload jsonb)
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  perform public.require_admin();
  if p_payload #>> '{recipe,id}' is distinct from p_id then
    raise exception 'wrong_id';
  end if;

  -- An approved part stays complete.
  update public.recipe_queue set payload = p_payload, updated_at = now()
  where id = p_id
    and (recipe_status <> 'approved'
      or public.queue_recipe_problem(p_payload) is null)
    and (photo_status <> 'approved'
      or public.queue_photo_problem(p_payload) is null);

  if not found then raise exception 'incomplete'; end if;
end;
$$;

create function public.admin_queue_decide(
  p_id text, p_part text, p_status text, p_note text default ''
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  item public.recipe_queue;
begin
  perform public.require_admin();
  select * into item from public.recipe_queue where id = p_id for update;
  if not found or p_part not in ('recipe', 'photo') then
    raise exception 'not_found';
  end if;
  if p_part = 'photo' and item.recipe_status <> 'approved' then
    raise exception 'recipe_first';
  end if;
  if p_status = 'approved' and (case p_part
    when 'recipe' then public.queue_recipe_problem(item.payload)
    else public.queue_photo_problem(item.payload)
  end) is not null then
    raise exception 'incomplete';
  end if;

  update public.recipe_queue set
    recipe_status =
      case when p_part = 'recipe' then p_status else recipe_status end,
    -- A recipe that is no longer approved takes its photo back too.
    photo_status = case
      when p_part = 'photo' then p_status
      when p_status <> 'approved' and photo_status = 'approved' then 'pending'
      else photo_status
    end,
    note = coalesce(p_note, ''),
    updated_at = now()
  where id = p_id;
end;
$$;

revoke execute on function public.admin_queue(text) from public, anon;
revoke execute on function public.admin_queue_item(text) from public, anon;
revoke execute on function public.admin_queue_save(text, jsonb)
  from public, anon;
revoke execute on function public.admin_queue_decide(text, text, text, text)
  from public, anon;
grant execute on function public.admin_queue(text) to authenticated;
grant execute on function public.admin_queue_item(text) to authenticated;
grant execute on function public.admin_queue_save(text, jsonb)
  to authenticated;
grant execute on function public.admin_queue_decide(text, text, text, text)
  to authenticated;
