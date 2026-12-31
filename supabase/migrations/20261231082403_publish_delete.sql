-- Publishing from the panel failed with "DELETE requires a WHERE clause":
-- calls through the API load `safeupdate`, which refuses a delete without
-- one. The SQL editor doesn't, so it was not seen there.

create or replace function public.empty_recipe_index_queue()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  ids text[];
begin
  -- Runs once for each noted recipe, and the first run does them all.
  if not exists (
    select 1 from public.recipe_index_queue where recipe_id = new.recipe_id
  ) then
    return null;
  end if;

  with done as (
    delete from public.recipe_index_queue
    where recipe_id is not null
    returning recipe_id
  )
  select array_agg(recipe_id) into ids from done;

  perform public.refresh_recipe_index(ids);

  return null;
end;
$$;
