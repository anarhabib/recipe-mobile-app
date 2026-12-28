-- A file may bring back a recipe that was sent for a change. Only the part
-- that was asked for is taken from the file and waits again; an approved part
-- stays exactly as it was approved. Every other recipe stays as it is.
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
      -- The recipe is approved: only the photo comes from the file.
      when q.recipe_status = 'approved' then jsonb_set(
        q.payload, '{photo}', coalesce(excluded.payload -> 'photo', '{}'))
      else excluded.payload
    end,
    recipe_status =
      case when q.recipe_status = 'redo' then 'pending'
        else q.recipe_status end,
    photo_status =
      case when q.photo_status = 'redo' then 'pending'
        else q.photo_status end,
    updated_at = now()
  where 'redo' in (q.recipe_status, q.photo_status)
    and 'rejected' not in (q.recipe_status, q.photo_status);
  get diagnostics changed = row_count;

  return changed;
end;
$$;
