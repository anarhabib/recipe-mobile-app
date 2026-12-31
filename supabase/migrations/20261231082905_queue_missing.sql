-- The list of the approval queue also says what each recipe lacks, so the
-- panel can filter by it. It has its own name, so that `admin_queue`, which
-- an older panel calls, stays as it is.

create function public.admin_queue_list(p_list text default 'waiting')
returns table (
  id text, title text, photo text,
  recipe_status text, photo_status text, doubts integer,
  has_recipe boolean, recipe_problem text, photo_problem text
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
    q.recipe_status, q.photo_status, public.queue_doubts(q.payload),
    jsonb_array_length(
      public.queue_list(q.payload #> '{recipe,ingredients}')) > 0
    and jsonb_array_length(
      public.queue_list(q.payload #> '{recipe,steps}')) > 0,
    -- What is in the app passed these checks when it was published.
    case when q.published_at is null
      then public.queue_recipe_problem(q.payload) end,
    case when q.published_at is null
      then public.queue_photo_problem(q.payload) end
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

revoke execute on function public.admin_queue_list(text) from public, anon;
grant execute on function public.admin_queue_list(text) to authenticated;
