-- Search and filters on the server, quick also with tens of thousands of
-- recipes. `recipe_index` has one row per recipe with everything a search
-- asks for, worked out beforehand. Nobody writes to it by hand: triggers
-- fill it again when a recipe, an ingredient or a kitchen changes.

create extension if not exists fuzzystrmatch with schema extensions;

-- A misspelled allergen would never match a user's choice, so it is refused.
alter table public.ingredients
  add constraint ingredients_allergens_check check (
    allergens || may_contain <@ array[
      'gluten', 'milk', 'eggs', 'fish', 'crustaceans', 'molluscs', 'peanuts',
      'tree_nuts', 'soy', 'sesame', 'celery', 'mustard', 'sulphites', 'lupin'
    ]
  );

-- The one ingredient a dish can be cooked without. Comes from
-- `optional_ingredients.dart`, where Anar approves each pair.
create table public.optional_ingredients (
  recipe_id text primary key references public.recipes (id) on delete cascade,
  ingredient_id text not null references public.ingredients (id)
);

create table public.recipe_index (
  recipe_id text primary key references public.recipes (id) on delete cascade,
  position integer not null,
  kitchen_id text not null,
  categories text[] not null,

  -- Gluten-free is worked out from the ingredients, not from the tag.
  diets text[] not null,

  -- One serving.
  calories numeric not null,
  protein numeric not null,
  carbs numeric not null,
  fat numeric not null,
  fiber numeric not null,
  is_healthy boolean not null,

  ingredient_ids text[] not null,

  -- What has to be at home: without tap water and basics such as salt.
  needed_ids text[] not null,

  allergens text[] not null,
  may_contain text[] not null,

  -- Nobody has looked at an ingredient, so the dish is never called safe.
  has_unknown boolean not null,

  -- The same without the optional ingredient, when there is one.
  optional_id text,
  other_allergens text[] not null,
  other_may_contain text[] not null,
  other_has_unknown boolean not null,

  name_words tsvector not null,
  words tsvector not null,

  -- The recipe without its steps, as the app reads it.
  card jsonb not null
);

create index recipe_index_position_idx
  on public.recipe_index (position, recipe_id);
create index recipe_index_kitchen_idx
  on public.recipe_index (kitchen_id, position, recipe_id);
create index recipe_index_categories_idx
  on public.recipe_index using gin (categories);
create index recipe_index_needed_idx
  on public.recipe_index using gin (needed_ids);
create index recipe_index_words_idx
  on public.recipe_index using gin (words);

-- Every word of every recipe, to find what a misspelled one was meant to be.
-- `sound` is the word as `search_sound` writes it.
create table public.search_words (
  word text primary key,
  sound text not null
);

create index search_words_prefix_idx
  on public.search_words (word text_pattern_ops);
create index search_words_sound_idx
  on public.search_words (sound text_pattern_ops);

-- The recipes to work out again before the transaction ends.
create table public.recipe_index_queue (recipe_id text primary key);

-- Text as search compares it, like `searchKey` in the app, and without the
-- accents of French or Spanish.
create function public.search_key(p_text text)
returns text
language sql
immutable
parallel safe
set search_path = ''
as $$
  select btrim(regexp_replace(
    lower(translate(
      p_text,
      'İIıƏəÖöÜüĞğŞşÇçЁёÉéÈèÊêËëÀàÂâÄäÁáÎîÏïÍíÔôÓóÛûÙùÚúÑñ' || U&'\0307',
      'iiieeoouuggssccееeeeeeeeeaaaaaaaaiiiiiioooouuuuuunn'
    )),
    '[^[:alnum:]]+', ' ', 'g'
  ));
$$;

-- A word as it sounds: sh, ch and gh are what people type for ş, ç and ğ,
-- and a doubled letter counts once. So shorba finds şorba, and brokoli finds
-- brokkoli. Only used when the word itself isn't found.
create function public.search_sound(p_word text)
returns text
language sql
immutable
parallel safe
set search_path = ''
as $$
  select regexp_replace(
    replace(replace(replace(p_word, 'sh', 's'), 'ch', 'c'), 'gh', 'g'),
    '([[:alpha:]])\1+', '\1', 'g'
  );
$$;

create function public.search_words_of(p_texts text[])
returns text[]
language sql
immutable
parallel safe
set search_path = ''
as $$
  select coalesce(array_agg(distinct word), '{}')
  from unnest(p_texts) as t (value),
    string_to_table(public.search_key(value), ' ') as word
  where word <> '';
$$;

-- What a food group counts as, see `FoodGroup` in the app and
-- docs/HEALTHY_FOOD.md. `portion` is in grams.
create view public.food_groups with (security_invoker = true) as
select * from (values
  ('vegetable', 'vegetables', 80, false),
  ('fruit', 'fruit', 80, false),
  ('dried-fruit', 'fruit', 30, false),
  ('whole-grain', 'grains', 21, false),
  ('dairy', 'dairy', 160, false),
  ('cheese', 'dairy', 28, false),
  ('lean-meat', 'protein', 57, false),
  ('egg', 'protein', 50, false),
  ('pulse', 'protein', 43, false),
  ('dry-pulse', 'protein', 17, false),
  ('seafood', 'protein', 37, true),
  ('nuts', 'protein', 14, true),
  ('soy', 'protein', 50, true),
  ('added-sugar', null, 1, false),
  ('processed-meat', null, 1, false),
  ('other', null, 1, false)
) as t (code, family, portion, has_good_fat);

-- `HealthyCheck.isHealthy` of the app, for each recipe of [p_ids].
create function public.healthy_recipes(p_ids text[])
returns setof text
language sql
stable
set search_path = ''
as $$
  with lines as (
    select
      l.recipe_id, i.food_group, i.saturates, i.sugars, i.salt,
      g.family, g.portion, g.has_good_fat,
      l.amount * i.grams_per_unit / r.servings as grams
    from public.recipe_ingredients l
    join public.recipes r on r.id = l.recipe_id
    join public.ingredients i on i.id = l.ingredient_id
    left join public.food_groups g on g.code = i.food_group
    where l.recipe_id = any (p_ids) and i.id <> 'water'
  ),
  families as (
    select recipe_id, family, sum(grams / portion) as portions
    from lines where family is not null
    group by recipe_id, family
  ),
  good as (
    select
      recipe_id,
      sum(portions) as portions,
      sum(portions) filter (where family in ('vegetables', 'fruit')) as fresh,
      count(*) filter (where portions >= 0.5) as kinds
    from families group by recipe_id
  ),
  totals as (
    select
      recipe_id,
      bool_and(coalesce(
        food_group is not null and saturates is not null
          and sugars is not null and salt is not null
          and food_group <> 'processed-meat',
        false
      )) as is_known_and_unprocessed,
      sum(grams) as weight,
      sum(grams) filter (where family in ('vegetables', 'fruit')) as fresh,
      sum(salt * grams / 100) as salt,
      sum(saturates * grams / 100) filter (where not has_good_fat)
        as saturates,
      sum(sugars * grams / 100) filter (where food_group = 'added-sugar')
        as added_sugar
    from lines group by recipe_id
  )
  select t.recipe_id
  from totals t join good g using (recipe_id)
  where t.is_known_and_unprocessed
    and g.fresh >= 0.9
    and g.portions >= 2
    and (g.kinds >= 2 or t.fresh >= t.weight * 0.9)
    and t.salt <= 5
    and coalesce(t.saturates, 0) <= 11
    and coalesce(t.added_sugar, 0) <= 25;
$$;

-- Works out the rows of [p_ids] again.
create function public.refresh_recipe_index(p_ids text[])
returns void
language plpgsql
set search_path = ''
as $$
begin
  with healthy as (
    select id from public.healthy_recipes(p_ids) as id
  ),
  lines as (
    select
      l.recipe_id, l.ingredient_id, l.position, l.amount, i.name,
      i.allergens, i.may_contain,
      l.amount * i.grams_per_unit / 100 as share,
      i.calories_per_100g, i.protein, i.carbs, i.fat, i.fiber,
      coalesce(i.sold ->> 'as', '') <> 'never' as is_shoppable,
      o.ingredient_id is not null as is_optional
    from public.recipe_ingredients l
    join public.ingredients i on i.id = l.ingredient_id
    left join public.optional_ingredients o
      on o.recipe_id = l.recipe_id and o.ingredient_id = l.ingredient_id
    where l.recipe_id = any (p_ids)
  ),
  totals as (
    select
      recipe_id,
      sum(calories_per_100g * share) as calories,
      sum(protein * share) as protein,
      sum(carbs * share) as carbs,
      sum(fat * share) as fat,
      sum(fiber * share) as fiber,
      array_agg(ingredient_id order by ingredient_id) as ingredient_ids,
      -- The basics are the ones of `PantryMatch.basicIds`.
      array_agg(ingredient_id order by ingredient_id) filter (
        where is_shoppable and ingredient_id not in (
          'salt', 'sugar', 'black-pepper', 'sunflower-oil', 'olive-oil',
          'corn-oil', 'rapeseed-oil'
        )
      ) as needed_ids,
      bool_or(allergens is null) as has_unknown,
      max(ingredient_id) filter (where is_optional) as optional_id,
      coalesce(
        bool_or(allergens is null) filter (where not is_optional), true
      ) as other_has_unknown,
      jsonb_agg(
        jsonb_build_object('ingredient_id', ingredient_id, 'amount', amount)
        order by position, ingredient_id
      ) as lines
    from lines group by recipe_id
  ),
  codes as (
    select
      recipe_id,
      array_agg(distinct code) filter (where is_sure) as allergens,
      array_agg(distinct code) filter (where not is_sure) as may_contain,
      array_agg(distinct code) filter (where is_sure and not is_optional)
        as other_allergens,
      array_agg(distinct code) filter (where not is_sure and not is_optional)
        as other_may_contain
    from lines, lateral (
      select unnest(allergens), true
      union all
      select unnest(may_contain), false
    ) as c (code, is_sure)
    group by recipe_id
  ),
  texts as (
    select
      l.recipe_id,
      array_agg(t.value) as contents
    from lines l, jsonb_each_text(l.name) as t
    where l.is_shoppable
    group by l.recipe_id
  )
  insert into public.recipe_index as old
  select
    r.id, r.position, r.kitchen_id, r.categories, d.diets,
    coalesce(t.calories, 0) / r.servings, coalesce(t.protein, 0) / r.servings,
    coalesce(t.carbs, 0) / r.servings, coalesce(t.fat, 0) / r.servings,
    coalesce(t.fiber, 0) / r.servings,
    exists (select 1 from healthy h where h.id = r.id),
    coalesce(t.ingredient_ids, '{}'), coalesce(t.needed_ids, '{}'),
    coalesce(c.allergens, '{}'), coalesce(c.may_contain, '{}'),
    -- Nothing can be said about a dish without ingredients either.
    coalesce(t.has_unknown, true),
    t.optional_id,
    coalesce(c.other_allergens, '{}'), coalesce(c.other_may_contain, '{}'),
    coalesce(t.other_has_unknown, true),
    array_to_tsvector(w.name_words), array_to_tsvector(w.words),
    jsonb_build_object(
      'id', r.id, 'kitchen_id', r.kitchen_id, 'categories', r.categories,
      'title', r.title, 'time_minutes', r.time_minutes,
      'difficulty', r.difficulty, 'servings', r.servings, 'diets', r.diets,
      'plate_colors', r.plate_colors, 'image', r.image,
      'photo_version', r.photo_version,
      'ingredients', coalesce(t.lines, '[]'::jsonb)
    )
  from public.recipes r
  join public.kitchens k on k.id = r.kitchen_id
  left join totals t on t.recipe_id = r.id
  left join codes c on c.recipe_id = r.id
  left join texts x on x.recipe_id = r.id
  cross join lateral (
    select
      array(select jsonb_each_text.value from jsonb_each_text(r.title)) as names
  ) n
  cross join lateral (
    select
      public.search_words_of(n.names) as name_words,
      public.search_words_of(
        n.names || x.contents
        || array(select jsonb_each_text.value from jsonb_each_text(k.name))
        || array(
          select jsonb_each_text.value from jsonb_each_text(k.short_name)
        )
      ) as words
  ) w
  cross join lateral (
    select array_remove(r.diets, 'gluten_free') || case
      when coalesce(t.has_unknown, true)
        or 'gluten' = any (c.allergens || c.may_contain) then '{}'::text[]
      else array['gluten_free']
    end as diets
  ) d
  where r.id = any (p_ids)
  on conflict (recipe_id) do update set
    position = excluded.position,
    kitchen_id = excluded.kitchen_id,
    categories = excluded.categories,
    diets = excluded.diets,
    calories = excluded.calories,
    protein = excluded.protein,
    carbs = excluded.carbs,
    fat = excluded.fat,
    fiber = excluded.fiber,
    is_healthy = excluded.is_healthy,
    ingredient_ids = excluded.ingredient_ids,
    needed_ids = excluded.needed_ids,
    allergens = excluded.allergens,
    may_contain = excluded.may_contain,
    has_unknown = excluded.has_unknown,
    optional_id = excluded.optional_id,
    other_allergens = excluded.other_allergens,
    other_may_contain = excluded.other_may_contain,
    other_has_unknown = excluded.other_has_unknown,
    name_words = excluded.name_words,
    words = excluded.words,
    card = excluded.card
  where old is distinct from excluded;

  insert into public.search_words
  select distinct word, public.search_sound(word)
  from public.recipe_index i, unnest(tsvector_to_array(i.words)) as word
  where i.recipe_id = any (p_ids)
  on conflict do nothing;
end;
$$;

-- The triggers only note which recipes changed. The work is done once, at
-- the end of the transaction, however many statements it had.

create function public.queue_changed_recipes()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if tg_table_name = 'recipes' then
    insert into public.recipe_index_queue
    select id from changed on conflict do nothing;
  elsif tg_table_name = 'ingredients' then
    insert into public.recipe_index_queue
    select distinct l.recipe_id
    from public.recipe_ingredients l join changed on id = l.ingredient_id
    on conflict do nothing;
  elsif tg_table_name = 'kitchens' then
    insert into public.recipe_index_queue
    select r.id from public.recipes r join changed on changed.id = r.kitchen_id
    on conflict do nothing;
  else
    insert into public.recipe_index_queue
    select distinct recipe_id from changed on conflict do nothing;
  end if;

  return null;
end;
$$;

create function public.empty_recipe_index_queue()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  ids text[];
begin
  -- Runs once for each noted recipe, and the first run does them all.
  if not exists (
    select 1 from public.recipe_index_queue where recipe_id = new.recipe_id
  ) then
    return null;
  end if;

  with done as (
    delete from public.recipe_index_queue returning recipe_id
  )
  select array_agg(recipe_id) into ids from done;

  perform public.refresh_recipe_index(ids);

  return null;
end;
$$;

create constraint trigger empty_recipe_index_queue
  after insert on public.recipe_index_queue
  deferrable initially deferred
  for each row execute function public.empty_recipe_index_queue();

create trigger queue_new after insert on public.recipes
  referencing new table as changed
  for each statement execute function public.queue_changed_recipes();
create trigger queue_updated after update on public.recipes
  referencing new table as changed
  for each statement execute function public.queue_changed_recipes();
create trigger queue_updated after update on public.ingredients
  referencing new table as changed
  for each statement execute function public.queue_changed_recipes();
create trigger queue_updated after update on public.kitchens
  referencing new table as changed
  for each statement execute function public.queue_changed_recipes();
create trigger queue_new after insert on public.recipe_ingredients
  referencing new table as changed
  for each statement execute function public.queue_changed_recipes();
create trigger queue_updated after update on public.recipe_ingredients
  referencing new table as changed
  for each statement execute function public.queue_changed_recipes();
create trigger queue_deleted after delete on public.recipe_ingredients
  referencing old table as changed
  for each statement execute function public.queue_changed_recipes();
create trigger queue_new after insert on public.optional_ingredients
  referencing new table as changed
  for each statement execute function public.queue_changed_recipes();
create trigger queue_updated after update on public.optional_ingredients
  referencing new table as changed
  for each statement execute function public.queue_changed_recipes();
create trigger queue_deleted after delete on public.optional_ingredients
  referencing old table as changed
  for each statement execute function public.queue_changed_recipes();

-- Whether a dish suits the user: `FoodSafety.isOffered` of the app. Unknown
-- is never safe, also when the user wants to see uncertain dishes.
create function public.suits_eater(
  p_dish public.recipe_index,
  p_allergens text[],
  p_ingredient_ids text[],
  p_hides_uncertain boolean
)
returns boolean
language sql
immutable
parallel safe
as $$
  select case
    when not (
      p_dish.allergens && p_allergens
      or p_dish.ingredient_ids && p_ingredient_ids
      or (p_dish.has_unknown and cardinality(p_allergens) > 0)
    ) then not (p_hides_uncertain and p_dish.may_contain && p_allergens)
    else p_dish.optional_id is not null
      and not (p_dish.other_allergens && p_allergens)
      and not (
        array_remove(p_dish.ingredient_ids, p_dish.optional_id)
        && p_ingredient_ids
      )
      and not (p_dish.other_has_unknown and cardinality(p_allergens) > 0)
      and not (p_hides_uncertain and p_dish.other_may_contain && p_allergens)
  end;
$$;

-- What to look for when the user typed [p_query]: every word must be there,
-- at least its start. A word that no recipe has is replaced by the nearest
-- ones. Null when nothing is typed.
create function public.search_query(p_query text)
returns tsquery
language plpgsql
stable
set search_path = ''
as $$
declare
  typed text;
  nearest text[];
  wanted tsquery;
begin
  for typed in
    select word
    from string_to_table(public.search_key(left(p_query, 80)), ' ') as word
    where word <> ''
    limit 6
  loop
    nearest := null;
    if length(typed) >= 3 and not exists (
      select 1 from public.search_words s where s.word like typed || '%'
    ) then
      nearest := public.nearest_words(typed);
    end if;

    wanted := coalesce(wanted && w.word, w.word) from (
      select string_agg(
        quote_literal(word) || ':*', ' | '
      )::tsquery as word
      from unnest(coalesce(nearest, array[typed])) as word
    ) w;
  end loop;

  return wanted;
end;
$$;

-- The words that a misspelled one may have been: the ones that sound the
-- same, else the word it starts with (soganli has sogan), else the ones with
-- the fewest wrong letters. Null when nothing is near.
create function public.nearest_words(p_typed text)
returns text[]
language sql
stable
set search_path = ''
as $$
  with same_sound as (
    select array_agg(word) as words from (
      select word from public.search_words
      where sound like public.search_sound(p_typed) || '%'
      order by length(word), word
      limit 12
    ) s
  ),
  stem as (
    select array[word] as words
    from public.search_words
    where length(word) >= 4 and p_typed like word || '%'
    order by length(word) desc
    limit 1
  ),
  near as (
    -- Compared with as many letters as were typed, because the user may
    -- still be typing.
    select word, least(
      extensions.levenshtein_less_equal(p_typed, word, 2),
      extensions.levenshtein_less_equal(
        p_typed, left(word, length(p_typed)), 2
      )
    ) as mistakes
    from public.search_words
    where length(p_typed) between 4 and 40
      and length(word) between length(p_typed) - 2 and length(p_typed) + 8
  ),
  best as (
    select array_agg(word order by word) as words from (
      select word, rank() over (order by mistakes) as place
      from near
      where mistakes <= case when length(p_typed) >= 7 then 2 else 1 end
      limit 200
    ) n
    where place = 1
  )
  select coalesce(
    (select words from same_sound),
    (select words from stem),
    (select words[1:12] from best)
  );
$$;

-- The one way to find recipes, for the app and for the AI function.
--
-- [p_after] is `next` of the last row of the page before. Rows come in this
-- order: found by the name, then by an ingredient or kitchen; with
-- [p_pantry_ids] the fewest missing ingredients first; and then in the order
-- of the catalog.
create function public.search_recipes(
  p_query text default null,
  p_category text default null,
  p_kitchen_id text default null,
  p_max_calories integer default null,
  p_diets text[] default '{}',
  p_healthy_only boolean default false,
  p_avoid_allergens text[] default '{}',
  p_avoid_ingredient_ids text[] default '{}',
  p_hides_uncertain boolean default true,
  p_pantry_ids text[] default null,
  p_max_missing integer default 2,
  p_after jsonb default null,
  p_limit integer default 30
)
returns table (card jsonb, missing_ids text[], next jsonb)
language plpgsql
stable
set search_path = ''
-- The filters differ from call to call, so each gets its own plan.
set plan_cache_mode = 'force_custom_plan'
as $$
declare
  avoid text[] := coalesce(p_avoid_allergens, '{}');
  avoid_ids text[] := coalesce(p_avoid_ingredient_ids, '{}');
  hides boolean := coalesce(p_hides_uncertain, true);
  most integer := least(greatest(coalesce(p_limit, 30), 1), 100);
  after_place integer := coalesce((p_after ->> 0)::integer, -1);
  after_position integer := coalesce((p_after ->> 1)::integer, -1);
  after_id text := coalesce(p_after ->> 2, '');
  wanted tsquery := public.search_query(p_query);
begin
  -- Never ignored: a code we don't know would let the allergen through.
  if not avoid <@ array[
    'gluten', 'milk', 'eggs', 'fish', 'crustaceans', 'molluscs', 'peanuts',
    'tree_nuts', 'soy', 'sesame', 'celery', 'mustard', 'sulphites', 'lupin'
  ] or array_position(avoid_ids, null) is not null then
    raise exception 'unknown_allergen' using errcode = '22023';
  end if;
  if cardinality(avoid_ids) > 1000 or cardinality(p_pantry_ids) > 1000 then
    raise exception 'too_many_ids' using errcode = '22023';
  end if;

  return query
  with found as (
    select
      i.recipe_id, i.position, m.missing,
      case
        when p_pantry_ids is not null then cardinality(m.missing)
        when wanted is null then 0
        when i.name_words @@ wanted then 0
        else 1
      end as place
    from public.recipe_index i
    left join lateral (
      select array(
        select id from unnest(i.needed_ids) as id
        where id <> all (p_pantry_ids)
      ) as missing
      where p_pantry_ids is not null
    ) m on true
    where (wanted is null or i.words @@ wanted)
      and (p_pantry_ids is null or i.needed_ids && p_pantry_ids)
      and (
        p_category is null
        or case p_category
          when 'fit' then i.calories <= 500 and i.protein >= 15
          else i.categories @> array[p_category]
        end
      )
      and (p_kitchen_id is null or i.kitchen_id = p_kitchen_id)
      and (p_max_calories is null or round(i.calories) <= p_max_calories)
      and i.diets @> coalesce(p_diets, '{}')
      and (not coalesce(p_healthy_only, false) or i.is_healthy)
      and public.suits_eater(i, avoid, avoid_ids, hides)
  ),
  page as (
    select f.* from found f
    where (f.place, f.position, f.recipe_id)
        > (after_place, after_position, after_id)
      and (p_pantry_ids is null or f.place <= coalesce(p_max_missing, 2))
    order by f.place, f.position, f.recipe_id
    limit most
  )
  select
    i.card, p.missing,
    jsonb_build_array(p.place, p.position, p.recipe_id)
  from page p join public.recipe_index i using (recipe_id)
  order by p.place, p.position, p.recipe_id;
end;
$$;

-- Everyone may read the index, as they may read the recipes, and only the
-- triggers write it.
alter table public.recipe_index enable row level security;
alter table public.search_words enable row level security;
alter table public.optional_ingredients enable row level security;
alter table public.recipe_index_queue enable row level security;

create policy "Everyone reads the recipe index"
  on public.recipe_index for select to anon, authenticated using (true);
create policy "Everyone reads the search words"
  on public.search_words for select to anon, authenticated using (true);
create policy "Everyone reads optional ingredients"
  on public.optional_ingredients for select to anon, authenticated
  using (true);

revoke all on
  public.recipe_index, public.search_words, public.optional_ingredients,
  public.recipe_index_queue, public.food_groups
from anon, authenticated;
grant select on
  public.recipe_index, public.search_words, public.optional_ingredients
to anon, authenticated;

revoke execute on function
  public.healthy_recipes(text[]),
  public.refresh_recipe_index(text[]),
  public.queue_changed_recipes(),
  public.empty_recipe_index_queue()
from public, anon, authenticated;

insert into public.optional_ingredients
select recipe_id, ingredient_id
from (values
  ('chicken-burrito-bowl', 'sour-cream'),
  ('chickpea-bowl', 'feta'),
  ('chicken-shish', 'thin-lavash'),
  ('lula-kebab', 'thin-lavash'),
  ('qutab-greens', 'butter'),
  ('minestrone', 'parmesan'),
  ('beef-tacos', 'cheddar'),
  ('bean-burrito', 'cheddar'),
  ('ezme', 'walnuts'),
  ('tekkadon', 'sesame-seeds'),
  ('chicken-okonomiyaki', 'sesame-seeds'),
  ('nasu-dengaku', 'sesame-seeds'),
  ('sunomono-cucumber-wakame', 'sesame-seeds')
) as t (recipe_id, ingredient_id)
where exists (select 1 from public.recipes where id = recipe_id);

-- The recipes that are there already.
select public.refresh_recipe_index(array(select id from public.recipes));
