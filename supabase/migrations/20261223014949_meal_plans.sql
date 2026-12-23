-- The meals planned for coming days, so the plan is there after signing in on
-- another phone. The columns are the diary's (meal_logs): the app makes the id
-- from the meal itself and a number, and an own meal has recipe_id =
-- 'own:' || id. A planned meal that was eaten moves to meal_logs.
--
-- As in the other lists of the account, user_id points to auth.users, and
-- recipe_id has no foreign key on purpose.

create table public.meal_plans (
  user_id uuid not null references auth.users (id) on delete cascade,
  id text not null check (char_length(id) <= 200),
  date date not null,
  meal text not null check (meal in ('breakfast', 'lunch', 'dinner', 'snack')),
  recipe_id text not null check (char_length(recipe_id) <= 100),
  servings double precision not null check (servings > 0),
  seq bigint generated always as identity,
  added_at timestamptz not null default now(),
  primary key (user_id, id)
);

alter table public.meal_plans enable row level security;

create policy "Users keep their own meal plan"
  on public.meal_plans for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

revoke all on public.meal_plans from anon, authenticated;
grant select, insert, update, delete on public.meal_plans to authenticated;
