-- The recipe catalog: what FakeRecipeRepository reads from the seed file.
-- Everyone may read it. Nobody can write to it from the app.

-- A text in three languages: {"az": "…", "ru": "…", "en": "…"}.
-- Azerbaijani is required, the app falls back to it.
create function public.is_localized_text(value jsonb)
returns boolean
language sql
immutable
set search_path = ''
as $$
  select coalesce(
    jsonb_typeof(value) = 'object'
      and jsonb_typeof(value -> 'az') = 'string'
      and btrim(value ->> 'az') <> ''
      and coalesce(jsonb_typeof(value -> 'ru'), 'string') = 'string'
      and coalesce(jsonb_typeof(value -> 'en'), 'string') = 'string',
    false
  );
$$;

-- `position` keeps the order of the seed file, which the app shows.

create table public.kitchens (
  id text primary key check (id ~ '^[a-z0-9-]+$'),
  position integer not null,
  name jsonb not null check (public.is_localized_text(name)),
  short_name jsonb not null check (public.is_localized_text(short_name)),
  image text
);

-- Nutrition is per 100 g. `sold` says how a shop sells the ingredient, see
-- assets/seed/README.md.
create table public.ingredients (
  id text primary key check (id ~ '^[a-z0-9-]+$'),
  position integer not null,
  name jsonb not null check (public.is_localized_text(name)),
  unit text not null
    check (unit in ('g', 'piece', 'sheet', 'tbsp', 'clove')),
  grams_per_unit numeric not null check (grams_per_unit > 0),
  calories_per_100g numeric not null check (calories_per_100g >= 0),
  protein numeric not null check (protein >= 0),
  carbs numeric not null check (carbs >= 0),
  fat numeric not null check (fat >= 0),
  fiber numeric not null check (fiber >= 0),
  color text not null check (color ~ '^#[0-9A-Fa-f]{6}$'),
  icon text not null,
  sold jsonb check (
    sold is null
    or coalesce(
      sold ->> 'as' in ('pack', 'weight', 'piece', 'bunch', 'never'),
      false
    )
  )
);

create table public.recipes (
  id text primary key check (id ~ '^[a-z0-9-]+$'),
  position integer not null,
  kitchen_id text not null references public.kitchens (id),
  categories text[] not null
    check (categories <@ array['bowl', 'breakfast', 'hearty', 'soup']),
  title jsonb not null check (public.is_localized_text(title)),
  time_minutes integer not null check (time_minutes > 0),
  difficulty text not null check (difficulty in ('easy', 'medium', 'hard')),
  servings integer not null check (servings > 0),
  diets text[] not null default '{}'
    check (diets <@ array['halal', 'vegetarian', 'gluten_free']),
  plate_colors text[] not null default '{}',
  image text
);

create index recipes_kitchen_id_idx on public.recipes (kitchen_id);

create table public.recipe_ingredients (
  recipe_id text not null references public.recipes (id) on delete cascade,
  ingredient_id text not null references public.ingredients (id),
  position integer not null,
  amount numeric not null check (amount > 0),
  primary key (recipe_id, ingredient_id)
);

create index recipe_ingredients_ingredient_id_idx
  on public.recipe_ingredients (ingredient_id);

create table public.recipe_steps (
  recipe_id text not null references public.recipes (id) on delete cascade,
  step_number integer not null check (step_number > 0),
  tag jsonb not null check (public.is_localized_text(tag)),
  title jsonb not null check (public.is_localized_text(title)),
  text jsonb not null check (public.is_localized_text(text)),
  timer_seconds integer check (timer_seconds > 0),
  ingredient_ids text[] not null default '{}',
  primary key (recipe_id, step_number)
);

-- Row Level Security: without a policy, nothing is allowed. Each table has
-- one policy, for reading.

alter table public.kitchens enable row level security;
alter table public.ingredients enable row level security;
alter table public.recipes enable row level security;
alter table public.recipe_ingredients enable row level security;
alter table public.recipe_steps enable row level security;

create policy "Everyone reads kitchens"
  on public.kitchens for select to anon, authenticated using (true);
create policy "Everyone reads ingredients"
  on public.ingredients for select to anon, authenticated using (true);
create policy "Everyone reads recipes"
  on public.recipes for select to anon, authenticated using (true);
create policy "Everyone reads recipe ingredients"
  on public.recipe_ingredients for select to anon, authenticated using (true);
create policy "Everyone reads recipe steps"
  on public.recipe_steps for select to anon, authenticated using (true);

-- A second lock: the app's roles don't even have the right to write.
revoke all on
  public.kitchens,
  public.ingredients,
  public.recipes,
  public.recipe_ingredients,
  public.recipe_steps
from anon, authenticated;

grant select on
  public.kitchens,
  public.ingredients,
  public.recipes,
  public.recipe_ingredients,
  public.recipe_steps
to anon, authenticated;
