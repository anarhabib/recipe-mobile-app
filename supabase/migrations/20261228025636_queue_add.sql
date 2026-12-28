-- Adds a file of new recipes to the queue: {id: payload, ...}. They all start
-- as pending, and one that is there already stays as it is.
create function public.admin_queue_add(p_items jsonb)
returns integer
language plpgsql
security definer
set search_path = ''
as $$
declare
  added integer;
begin
  perform public.require_admin();
  if jsonb_typeof(p_items) is distinct from 'object' or exists (
    select 1 from jsonb_each(p_items) as i
    where i.value #>> '{recipe,id}' is distinct from i.key
  ) then raise exception 'wrong_file'; end if;

  insert into public.recipe_queue (id, payload)
  select i.key, i.value from jsonb_each(p_items) as i
  on conflict (id) do nothing;
  get diagnostics added = row_count;

  return added;
end;
$$;

revoke execute on function public.admin_queue_add(jsonb) from public, anon;
grant execute on function public.admin_queue_add(jsonb) to authenticated;
