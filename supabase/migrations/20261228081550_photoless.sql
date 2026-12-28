-- A recipe may be published without a photo, when the admin says so: the app
-- shows our own illustration until a photo is added. The admin's own photos
-- need no license and no link.

-- What stops the photo step from being approved, or null. `without` says
-- that the recipe goes out with the illustration, `own` that we took the
-- photo ourselves.
create or replace function public.queue_photo_problem(p jsonb)
returns text
language sql
immutable
set search_path = ''
as $$
  select case
    when p #>> '{photo,without}' = 'true'
      and coalesce(p #>> '{photo,url}', '') = '' then null
    when coalesce(p #>> '{photo,url}', '') !~ '^https://' then 'photo'
    when p #>> '{photo,own}' = 'true' then null
    when coalesce(p #>> '{photo,author}', '') = '' then 'author'
    when coalesce(p #>> '{photo,license}', '') = '' then 'license'
    when coalesce(p #>> '{photo,source_url}', '') !~ '^https://' then 'link'
  end;
$$;

-- Refuses a photo that can't be shown: not uploaded, or without a license.
create function public.check_photo(p_id text, p jsonb)
returns void
language plpgsql
set search_path = ''
as $$
begin
  if (
    select count(*) from storage.objects
    where bucket_id = 'catalog-photos'
      and name in ('card/' || p_id || '.jpg', 'full/' || p_id || '.jpg')
  ) <> 2 then raise exception 'no_photo'; end if;
  if p #>> '{photo,own}' is distinct from 'true'
    and public.license_url(p #>> '{photo,license}') is null
  then raise exception 'license'; end if;
end;
$$;

-- Our own photos need no credit. CC BY asks to say what was changed, so that
-- stands next to the author.
create function public.publish_credit(p_id text, p jsonb)
returns void
language plpgsql
set search_path = ''
as $$
begin
  if coalesce(p #>> '{photo,url}', '') = ''
    or p #>> '{photo,own}' = 'true'
  then return; end if;

  insert into public.photo_credits (
    recipe_id, title, source_url, author, license, license_url
  )
  values (
    p_id,
    coalesce(nullif(p #>> '{photo,title}', ''), p #>> '{recipe,title,en}'),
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

create or replace function public.publish_rows(p jsonb)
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
    case when coalesce(p #>> '{photo,url}', '') <> '' then dish || '.jpg' end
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

  perform public.publish_credit(dish, p);
end;
$$;

create or replace function public.admin_publish(p_id text)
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
  if coalesce(item.payload #>> '{photo,url}', '') <> '' then
    perform public.check_photo(p_id, item.payload);
  end if;

  perform public.publish_rows(item.payload);
  update public.recipe_queue set published_at = now() where id = p_id;
end;
$$;

-- Gives a published recipe the photo that it went out without.
create function public.admin_add_photo(p_id text, p_photo jsonb)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  added constant jsonb := jsonb_build_object('photo', p_photo - 'without');
  item public.recipe_queue;
  full_payload jsonb;
begin
  perform public.require_admin();
  select * into item from public.recipe_queue where id = p_id for update;
  if not found or item.published_at is null then
    raise exception 'not_found';
  end if;
  if public.queue_photo_problem(added) is not null then
    raise exception 'incomplete';
  end if;
  full_payload := item.payload || added;
  perform public.check_photo(p_id, full_payload);

  update public.recipes set image = p_id || '.jpg'
  where id = p_id and image is null;
  if not found then raise exception 'exists'; end if;

  perform public.publish_credit(p_id, full_payload);
  update public.recipe_queue set payload = full_payload, updated_at = now()
  where id = p_id;
end;
$$;

revoke execute on function public.check_photo(text, jsonb)
  from public, anon, authenticated;
revoke execute on function public.publish_credit(text, jsonb)
  from public, anon, authenticated;
revoke execute on function public.admin_add_photo(text, jsonb)
  from public, anon;
grant execute on function public.admin_add_photo(text, jsonb)
  to authenticated;

-- What is in the catalog can't be changed through the queue any more, except
-- for the photo of a recipe that went out without one. The trigger
-- `keep_published` stays as it is; only what it allows changes.
create or replace function public.keep_published()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if coalesce(old.payload #>> '{photo,url}', '') = ''
    and new.payload - 'photo' = old.payload - 'photo'
    and new.recipe_status = old.recipe_status
    and new.photo_status = old.photo_status
    and new.published_at = old.published_at
  then return new; end if;

  raise exception 'published';
end;
$$;

-- A file may bring back a recipe that was sent for a change, and may bring
-- the photo that a waiting one lacks. Only the part that was asked for is
-- taken from the file and waits again; an approved part stays exactly as it
-- was approved. Every other recipe stays as it is.
create or replace function public.admin_queue_add(p_items jsonb)
returns integer
language plpgsql
security definer
set search_path = ''
as $$
declare
  changed integer;
begin
  perform public.require_admin();
  if jsonb_typeof(p_items) is distinct from 'object' or exists (
    select 1 from jsonb_each(p_items) as i
    where i.value #>> '{recipe,id}' is distinct from i.key
  ) then raise exception 'wrong_file'; end if;

  insert into public.recipe_queue as q (id, payload)
  select i.key, i.value from jsonb_each(p_items) as i
  on conflict (id) do update set
    payload = case
      -- The recipe is approved, or only its photo is missing: the rest
      -- stays, also what was changed in the panel.
      when q.recipe_status = 'approved'
        or 'redo' not in (q.recipe_status, q.photo_status)
      then jsonb_set(
        q.payload, '{photo}', coalesce(excluded.payload -> 'photo', '{}'))
      else excluded.payload
    end,
    recipe_status =
      case when q.recipe_status = 'redo' then 'pending'
        else q.recipe_status end,
    photo_status =
      case when q.photo_status = 'redo'
        or coalesce(q.payload #>> '{photo,url}', '') = '' then 'pending'
        else q.photo_status end,
    updated_at = now()
  where q.published_at is null
    and 'rejected' not in (q.recipe_status, q.photo_status)
    and (
      'redo' in (q.recipe_status, q.photo_status)
      or (
        coalesce(q.payload #>> '{photo,url}', '') = ''
        and coalesce(excluded.payload #>> '{photo,url}', '') <> ''
      )
    );
  get diagnostics changed = row_count;

  return changed;
end;
$$;
