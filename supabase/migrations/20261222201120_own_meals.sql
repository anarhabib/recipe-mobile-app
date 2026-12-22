-- The meals users put together from ingredients (task 5.4). Only what the
-- meal is made of is kept: the app works out the calories from the
-- ingredients' newest values, so no number is stored here.
--
-- A diary line points to an own meal with `meal_logs.recipe_id` =
-- 'own:' || id. That column stays as it is, so older app versions keep
-- syncing: they find no recipe with such an id and leave the meal out.
--
-- `lines` is a JSON list of {"ingredient_id": text, "amount": number}. The
-- limits are wide on purpose: the app has its own, which may change.

create table public.own_meals (
  user_id uuid not null references auth.users (id) on delete cascade,
  id text not null check (char_length(id) between 1 and 40),
  name text not null check (char_length(name) between 1 and 200),
  servings integer not null check (servings between 1 and 100),
  lines jsonb not null default '[]'::jsonb
    check (jsonb_typeof(lines) = 'array' and jsonb_array_length(lines) <= 200),
  is_hidden boolean not null default false,
  seq bigint generated always as identity,
  added_at timestamptz not null default now(),
  primary key (user_id, id)
);

alter table public.own_meals enable row level security;

create policy "Users keep their own meals"
  on public.own_meals for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

revoke all on public.own_meals from anon, authenticated;
grant select, insert, update, delete on public.own_meals to authenticated;
