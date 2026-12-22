-- AI in Plus (Phase 10): the switches, the daily limits, and the mark of a
-- meal whose amounts come from a photo.

-- Off, and only for Plus. Google may use what is sent to its free tier, and
-- its terms don't allow that tier for users in the EEA, Switzerland and the
-- UK, so they stay off for everyone else until we pay for the AI.
insert into public.feature_flags (key, plan_required)
values ('plate_photo', 'plus'), ('fridge_photo', 'plus'), ('pantry_idea', 'plus')
on conflict (key) do nothing;

-- How many times a user called a feature on one day in Baku.
create table public.usage_counters (
  user_id uuid not null references auth.users (id) on delete cascade,
  feature text not null check (feature ~ '^[a-z0-9_]+$'),
  day date not null,
  count integer not null default 0 check (count >= 0),
  primary key (user_id, feature, day)
);

-- For everyone's total of a day.
create index usage_counters_day_idx on public.usage_counters (day);

-- No policy on purpose: only the server reads and writes it.
alter table public.usage_counters enable row level security;
revoke all on public.usage_counters from anon, authenticated;
grant select, insert, update, delete on public.usage_counters to service_role;

-- Counts one AI call and answers 'ok', or answers why it may not be made:
-- 'off', 'needs_plus', 'daily_limit' (the user's own limit) or 'busy' (the
-- limit of all users together). The switch and the plan are checked here
-- too, because a changed app could skip its own check.
create function public.take_ai_turn(
  p_user_id uuid,
  p_feature text,
  p_user_cap integer,
  p_total_cap integer
)
returns text
language plpgsql
security invoker
set search_path = ''
as $$
declare
  today constant date := (now() at time zone 'Asia/Baku')::date;
  needed_plan text;
  has_plus boolean;
  used integer;
begin
  select plan_required into needed_plan
  from public.feature_flags
  where key = p_feature and enabled;

  if not found then
    return 'off';
  end if;

  select exists (
    select 1 from public.profiles
    where id = p_user_id
      and plan = 'plus'
      and (plan_until is null or plan_until > now())
  ) into has_plus;

  if needed_plan = 'plus' and not has_plus then
    return 'needs_plus';
  end if;

  -- One call at a time, so two at once can't both take the last turn.
  perform pg_advisory_xact_lock(hashtext('take_ai_turn'));

  select coalesce(sum(count), 0) into used
  from public.usage_counters
  where user_id = p_user_id and day = today;

  if used >= p_user_cap then
    return 'daily_limit';
  end if;

  select coalesce(sum(count), 0) into used
  from public.usage_counters
  where day = today;

  if used >= p_total_cap then
    return 'busy';
  end if;

  insert into public.usage_counters as counter (user_id, feature, day, count)
  values (p_user_id, p_feature, today, 1)
  on conflict (user_id, feature, day) do update set count = counter.count + 1;

  -- Old days are of no use.
  delete from public.usage_counters
  where user_id = p_user_id and day < today - 30;

  return 'ok';
end;
$$;

revoke all on function public.take_ai_turn(uuid, text, integer, integer)
  from public, anon, authenticated;
grant execute on function public.take_ai_turn(uuid, text, integer, integer)
  to service_role;

-- True when a photo gave the amounts, so the app shows its numbers with ≈.
-- Older apps leave it out, and then it stays as it is.
alter table public.own_meals
  add column is_estimate boolean not null default false;
