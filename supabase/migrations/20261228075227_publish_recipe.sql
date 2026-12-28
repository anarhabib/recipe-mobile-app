-- Moves an approved recipe from the queue into the catalog, in one go. The
-- admin approves as many as they like and publishes them when they choose.
-- The panel uploads the two photos first.

-- Who took each published photo. The photos that ship with the app keep
-- their credits in assets/images/recipes/CREDITS.md.
create table public.photo_credits (
  recipe_id text primary key references public.recipes (id) on delete cascade,
  title text not null check (title <> ''),
  source_url text not null check (source_url like 'https://%'),
  author text not null check (author <> ''),
  license text not null check (license <> ''),
  license_url text not null check (license_url like 'https://%')
);

alter table public.photo_credits enable row level security;
revoke all on public.photo_credits from anon, authenticated;
grant select on public.photo_credits to anon, authenticated;
create policy "Everyone reads the photo credits"
  on public.photo_credits for select to anon, authenticated using (true);

alter table public.recipe_queue add column published_at timestamptz;

-- Whether no recipe in the catalog shows the photo at this path, which looks
-- like `card/<file>`.
create function public.is_free_photo(p_path text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select not exists (
    select 1 from public.recipes where image = split_part(p_path, '/', 2)
  );
$$;

revoke execute on function public.is_free_photo(text) from public, anon;
grant execute on function public.is_free_photo(text) to authenticated;

-- The admin may upload photos of new recipes from the panel, never over the
-- photo of a recipe that is in the catalog.
create policy "Admins upload catalog photos"
  on storage.objects for insert to authenticated
  with check (
    bucket_id = 'catalog-photos' and public.is_admin()
    and public.is_free_photo(name)
  );
create policy "Admins replace catalog photos"
  on storage.objects for update to authenticated
  using (
    bucket_id = 'catalog-photos' and public.is_admin()
    and public.is_free_photo(name)
  );
create policy "Admins see catalog photos"
  on storage.objects for select to authenticated
  using (bucket_id = 'catalog-photos' and public.is_admin());

-- The page of a Creative Commons license, or null for one we don't take.
create function public.license_url(p_license text)
returns text
language sql
immutable
set search_path = ''
as $$
  select case
    when p_license ~ '^CC0' then
      'https://creativecommons.org/publicdomain/zero/1.0/'
    when p_license ~ '^CC BY(-SA)? [1-4]\.[05]$' then
      'https://creativecommons.org/licenses/'
      || lower(split_part(substr(p_license, 4), ' ', 1)) || '/'
      || split_part(p_license, ' ', 3) || '/'
  end;
$$;

create function public.publish_ingredients(p jsonb)
returns void
language plpgsql
set search_path = ''
as $$
begin
  -- One that is in the catalog already stays as it is.
  insert into public.ingredients (
    id, position, name, unit, grams_per_unit, calories_per_100g, protein,
    carbs, fat, fiber, saturates, sugars, salt, food_group, color, icon,
    sold, is_approximate, allergens, may_contain
  )
  select
    i ->> 'id',
    (select coalesce(max(position), 0) from public.ingredients) + n,
    i -> 'name', i ->> 'unit', (i ->> 'grams_per_unit')::numeric,
    (i ->> 'calories_per_100g')::numeric, (i ->> 'protein')::numeric,
    (i ->> 'carbs')::numeric, (i ->> 'fat')::numeric,
    (i ->> 'fiber')::numeric, (i ->> 'saturates')::numeric,
    (i ->> 'sugars')::numeric, (i ->> 'salt')::numeric, i ->> 'food_group',
    i ->> 'color', i ->> 'icon', nullif(i -> 'sold', 'null'),
    coalesce((i ->> 'approximate')::boolean, false),
    -- `queue_recipe_problem` has made sure that the list is there.
    array(select jsonb_array_elements_text(i -> 'allergens')),
    array(
      select jsonb_array_elements_text(public.queue_list(i -> 'may_contain'))
    )
  from jsonb_array_elements(public.queue_list(p -> 'new_ingredients'))
    with ordinality as fresh (i, n)
  where not exists (
    select 1 from public.ingredients where id = i ->> 'id'
  );
end;
$$;

create function public.publish_rows(p jsonb)
returns void
language plpgsql
set search_path = ''
as $$
declare
  r constant jsonb := p -> 'recipe';
  dish constant text := r ->> 'id';
begin
  insert into public.kitchens (id, position, name, short_name)
  select r ->> 'kitchen_id',
    (select coalesce(max(position), 0) + 1 from public.kitchens),
    p #> '{new_kitchen,name}', p #> '{new_kitchen,short_name}'
  where not exists (
    select 1 from public.kitchens where id = r ->> 'kitchen_id'
  );

  perform public.publish_ingredients(p);

  -- A recipe that is in the catalog is never written over.
  insert into public.recipes (
    id, position, kitchen_id, categories, title, time_minutes, difficulty,
    servings, diets, plate_colors, image
  )
  values (
    dish, (select coalesce(max(position), 0) + 1 from public.recipes),
    r ->> 'kitchen_id',
    array(select jsonb_array_elements_text(
      public.queue_list(r -> 'categories'))),
    r -> 'title', (r ->> 'time_minutes')::integer, r ->> 'difficulty',
    (r ->> 'servings')::integer,
    array(select jsonb_array_elements_text(public.queue_list(r -> 'diets'))),
    array(select jsonb_array_elements_text(
      public.queue_list(r -> 'plate_colors'))),
    dish || '.jpg'
  );

  insert into public.recipe_ingredients (
    recipe_id, ingredient_id, position, amount
  )
  select dish, line ->> 'ingredient_id', n - 1, (line ->> 'amount')::numeric
  from jsonb_array_elements(r -> 'ingredients') with ordinality as l (line, n);

  insert into public.recipe_steps (
    recipe_id, step_number, tag, title, text, timer_seconds, ingredient_ids
  )
  select dish, n, step -> 'tag', step -> 'title', step -> 'text',
    (step ->> 'timer_seconds')::integer,
    array(select jsonb_array_elements_text(
      public.queue_list(step -> 'ingredient_ids')))
  from jsonb_array_elements(r -> 'steps') with ordinality as s (step, n);

  -- CC BY asks to say what was changed, so it stands next to the author.
  insert into public.photo_credits (
    recipe_id, title, source_url, author, license, license_url
  )
  values (
    dish, coalesce(nullif(p #>> '{photo,title}', ''), r #>> '{title,en}'),
    p #>> '{photo,source_url}',
    (p #>> '{photo,author}')
      || coalesce(' (' || nullif(p #>> '{photo,changes}', '') || ')', '')
      || case when (p #>> '{photo,ai_edited}')::boolean then ' (AI edit)'
        else '' end,
    p #>> '{photo,license}',
    public.license_url(p #>> '{photo,license}')
  );
end;
$$;

revoke execute on function public.publish_ingredients(jsonb)
  from public, anon, authenticated;
revoke execute on function public.publish_rows(jsonb)
  from public, anon, authenticated;

create function public.admin_publish(p_id text)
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
  if not found then raise exception 'not_found'; end if;
  if item.published_at is not null then raise exception 'published'; end if;
  if item.recipe_status <> 'approved' or item.photo_status <> 'approved' then
    raise exception 'not_approved';
  end if;
  if public.queue_recipe_problem(item.payload) is not null
    or public.queue_photo_problem(item.payload) is not null
    or item.payload #>> '{recipe,id}' is distinct from p_id
  then raise exception 'incomplete'; end if;
  if exists (
    select 1 from public.recipes where id = p_id or image = p_id || '.jpg'
  ) then raise exception 'exists'; end if;
  if (
    select count(*) from storage.objects
    where bucket_id = 'catalog-photos'
      and name in ('card/' || p_id || '.jpg', 'full/' || p_id || '.jpg')
  ) <> 2 then raise exception 'no_photo'; end if;
  if public.license_url(item.payload #>> '{photo,license}') is null then
    raise exception 'license';
  end if;

  perform public.publish_rows(item.payload);
  update public.recipe_queue set published_at = now() where id = p_id;
end;
$$;

revoke execute on function public.admin_publish(text) from public, anon;
grant execute on function public.admin_publish(text) to authenticated;

-- What is in the catalog can't be changed through the queue any more.
create function public.keep_published()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  raise exception 'published';
end;
$$;

revoke execute on function public.keep_published()
  from public, anon, authenticated;

create trigger keep_published
  before update on public.recipe_queue
  for each row when (old.published_at is not null)
  execute function public.keep_published();

-- One of five lists: waiting, redo, rejected, approved or published.
create or replace function public.admin_queue(p_list text default 'waiting')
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
    when q.published_at is not null then 'published'
    when 'rejected' in (q.recipe_status, q.photo_status) then 'rejected'
    when 'redo' in (q.recipe_status, q.photo_status) then 'redo'
    when q.photo_status = 'approved' then 'approved'
    else 'waiting'
  end
  order by q.created_at, q.id
  limit 1000;
end;
$$;
