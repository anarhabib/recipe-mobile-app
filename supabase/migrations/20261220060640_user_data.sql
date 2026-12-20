-- What a user keeps in the account: favorites, pantry, basket and diary.
-- One row per thing, so two phones can change different things at the same
-- time.
--
-- user_id points to auth.users and not to profiles: the profile is made only
-- when the user picks a @name. Deleting the account deletes these rows too.
--
-- recipe_id and ingredient_id have no foreign keys on purpose. A recipe we
-- take out must not delete meals from a diary or stop a phone from saving.
--
-- seq keeps the order in which things were added.

create table public.favorites (
  user_id uuid not null references auth.users (id) on delete cascade,
  recipe_id text not null check (char_length(recipe_id) <= 100),
  seq bigint generated always as identity,
  added_at timestamptz not null default now(),
  primary key (user_id, recipe_id)
);

create table public.pantry_items (
  user_id uuid not null references auth.users (id) on delete cascade,
  ingredient_id text not null check (char_length(ingredient_id) <= 100),
  seq bigint generated always as identity,
  added_at timestamptz not null default now(),
  primary key (user_id, ingredient_id)
);

-- The recipes in the basket, with what to buy for each and what is bought.
create table public.basket_recipes (
  user_id uuid not null references auth.users (id) on delete cascade,
  recipe_id text not null check (char_length(recipe_id) <= 100),
  servings integer not null check (servings > 0),
  ingredient_ids text[] not null check (cardinality(ingredient_ids) <= 200),
  bought_ids text[] not null default '{}'
    check (cardinality(bought_ids) <= 200),
  seq bigint generated always as identity,
  added_at timestamptz not null default now(),
  primary key (user_id, recipe_id)
);

-- What the user typed into the basket. The name is the identity.
create table public.basket_own_items (
  user_id uuid not null references auth.users (id) on delete cascade,
  name text not null check (char_length(name) <= 500),
  amount double precision,
  unit text check (char_length(unit) <= 20),
  is_bought boolean not null default false,
  seq bigint generated always as identity,
  added_at timestamptz not null default now(),
  primary key (user_id, name)
);

-- The app makes the id from the meal itself and a number, so the same meal
-- can be eaten twice on a day.
create table public.meal_logs (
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

alter table public.favorites enable row level security;
alter table public.pantry_items enable row level security;
alter table public.basket_recipes enable row level security;
alter table public.basket_own_items enable row level security;
alter table public.meal_logs enable row level security;

create policy "Users keep their own favorites"
  on public.favorites for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

create policy "Users keep their own pantry"
  on public.pantry_items for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

create policy "Users keep their own basket"
  on public.basket_recipes for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

create policy "Users keep their own basket items"
  on public.basket_own_items for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

create policy "Users keep their own diary"
  on public.meal_logs for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

revoke all on
  public.favorites, public.pantry_items, public.basket_recipes,
  public.basket_own_items, public.meal_logs
  from anon, authenticated;
grant select, insert, update, delete on
  public.favorites, public.pantry_items, public.basket_recipes,
  public.basket_own_items, public.meal_logs
  to authenticated;
