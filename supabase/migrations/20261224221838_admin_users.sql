-- The panel's list of accounts: who, which plan and how many AI calls. It
-- never gives what was sent to the AI, a diary or a recipe.
create function public.admin_users()
returns table (
  id uuid,
  email text,
  handle text,
  is_plus boolean,
  plan_until timestamptz,
  ai_today bigint,
  ai_month bigint,
  created_at timestamptz
)
language plpgsql
stable
security definer
set search_path = ''
as $$
#variable_conflict use_column
declare
  today constant date := (now() at time zone 'Asia/Baku')::date;
begin
  perform public.require_admin();

  return query
  select
    u.id, u.email::text, p.handle,
    coalesce(
      p.plan = 'plus' and (p.plan_until is null or p.plan_until > now()),
      false
    ),
    p.plan_until,
    coalesce(sum(c.count) filter (where c.day = today), 0),
    coalesce(sum(c.count), 0),
    u.created_at
  from auth.users u
  left join public.profiles p on p.id = u.id
  left join public.usage_counters c
    on c.user_id = u.id and c.day > today - 30
  group by u.id, p.id
  order by u.created_at desc
  limit 1000;
end;
$$;

revoke all on function public.admin_users() from public, anon, authenticated;
grant execute on function public.admin_users() to authenticated;
