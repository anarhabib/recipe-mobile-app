-- How many dishes somebody cooked and shared, for the badges on their
-- profile. Only the number, like the number under a recipe.
create function public.cooks_by(p_user_id uuid)
returns bigint
language sql
stable
security definer
set search_path = ''
as $$
  select count(*)
  from public.shown_cooked_posts c
  where c.user_id = p_user_id
    and not public.is_blocked_pair(p_user_id, (select auth.uid()));
$$;

revoke all on function public.cooks_by(uuid) from public, anon, authenticated;

grant execute on function public.cooks_by(uuid) to authenticated;
