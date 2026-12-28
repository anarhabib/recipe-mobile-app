-- What stops the recipe from being approved, or null.
create or replace function public.queue_recipe_problem(p jsonb)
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
  -- A kitchen the catalog lacks comes with its names, in `new_kitchen`.
  if not exists (
    select 1 from public.kitchens where id = r ->> 'kitchen_id'
  ) and not (
    coalesce(p #>> '{new_kitchen,id}', '') = coalesce(r ->> 'kitchen_id', '?')
    and public.queue_text(p #> '{new_kitchen,name}')
    and public.queue_text(p #> '{new_kitchen,short_name}')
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
