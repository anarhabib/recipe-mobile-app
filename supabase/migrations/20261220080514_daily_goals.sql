-- The user's goals for a day, one row per nutrient that isn't the app's
-- standard one. The body they are worked out from (height, weight) stays on
-- the phone and never comes here.
--
-- The limits here are wide on purpose: the app has its own, which may change.

create table public.daily_goals (
  user_id uuid not null references auth.users (id) on delete cascade,
  nutrient text not null
    check (nutrient in ('calories', 'protein', 'carbs', 'fat', 'fiber')),
  amount integer not null check (amount between 1 and 10000),
  seq bigint generated always as identity,
  added_at timestamptz not null default now(),
  primary key (user_id, nutrient)
);

alter table public.daily_goals enable row level security;

create policy "Users keep their own goals"
  on public.daily_goals for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

revoke all on public.daily_goals from anon, authenticated;
grant select, insert, update, delete on public.daily_goals to authenticated;
