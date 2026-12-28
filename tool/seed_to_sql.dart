import 'dart:convert';
import 'dart:io';

import 'package:nush/features/recipes/domain/services/optional_ingredients.dart';

/// Writes `supabase/seed.sql` from `recipes.json` and `ingredients.json` in
/// `assets/seed/`, so everything is typed in only one place.
///
/// Run it after every change of the seed: `dart run tool/seed_to_sql.dart`.
void main() {
  final seed = File('assets/seed/recipes.json').readAsStringSync();
  final more = File('assets/seed/ingredients.json').readAsStringSync();

  File('supabase/seed.sql')
      .writeAsStringSync(seedToSql(seed, moreIngredients: more));
}

/// The SQL that puts every recipe of [seedJson] into the database, and the
/// ingredients of [moreIngredients] after the ones the recipes use. Running
/// it again updates what is there.
String seedToSql(String seedJson, {required String moreIngredients}) {
  final seed = jsonDecode(seedJson) as Map<String, Object?>;
  final more = jsonDecode(moreIngredients) as Map<String, Object?>;
  final json = jsonEncode({
    ...seed,
    'ingredients': [
      ...seed['ingredients']! as List<Object?>,
      ...more['ingredients']! as List<Object?>,
    ],
    'optional_ingredients': optionalIngredients,
  });
  if (json.contains(_quote)) {
    throw const FormatException('The seed contains the SQL quote $_quote');
  }

  return _template.replaceFirst('{{seed}}', '$_quote$json$_quote');
}

/// Between two of these, Postgres reads every letter as it is.
const _quote = r'$seed$';

const _template = '''
-- Made by tool/seed_to_sql.dart from recipes.json and ingredients.json in
-- assets/seed/.
-- Don't change it by hand.

begin;

create temporary table seed on commit drop as
select {{seed}}::jsonb as data;

insert into public.kitchens (id, position, name, short_name, image)
select k ->> 'id', n, k -> 'name', k -> 'short_name', k ->> 'image'
from seed, jsonb_array_elements(data -> 'kitchens') with ordinality as t (k, n)
on conflict (id) do update set
  position = excluded.position,
  name = excluded.name,
  short_name = excluded.short_name,
  image = excluded.image;

insert into public.ingredients (
  id, position, name, unit, grams_per_unit, calories_per_100g,
  protein, carbs, fat, fiber, saturates, sugars, salt, food_group,
  color, icon, sold, is_approximate, allergens, may_contain
)
select
  i ->> 'id', n, i -> 'name', i ->> 'unit',
  (i ->> 'grams_per_unit')::numeric, (i ->> 'calories_per_100g')::numeric,
  (i ->> 'protein')::numeric, (i ->> 'carbs')::numeric,
  (i ->> 'fat')::numeric, (i ->> 'fiber')::numeric,
  (i ->> 'saturates')::numeric, (i ->> 'sugars')::numeric,
  (i ->> 'salt')::numeric, i ->> 'food_group',
  i ->> 'color', i ->> 'icon', i -> 'sold',
  coalesce((i ->> 'approximate')::boolean, false),
  -- Missing stays null, which means that nobody has looked. An empty list
  -- would say that it has none.
  case when jsonb_typeof(i -> 'allergens') = 'array' then
    array(select jsonb_array_elements_text(i -> 'allergens'))
  end,
  array(select jsonb_array_elements_text(
    coalesce(i -> 'may_contain', '[]'::jsonb)))
from seed,
  jsonb_array_elements(data -> 'ingredients') with ordinality as t (i, n)
on conflict (id) do update set
  position = excluded.position,
  name = excluded.name,
  unit = excluded.unit,
  grams_per_unit = excluded.grams_per_unit,
  calories_per_100g = excluded.calories_per_100g,
  protein = excluded.protein,
  carbs = excluded.carbs,
  fat = excluded.fat,
  fiber = excluded.fiber,
  saturates = excluded.saturates,
  sugars = excluded.sugars,
  salt = excluded.salt,
  food_group = excluded.food_group,
  color = excluded.color,
  icon = excluded.icon,
  sold = excluded.sold,
  is_approximate = excluded.is_approximate,
  allergens = excluded.allergens,
  may_contain = excluded.may_contain;

insert into public.recipes (
  id, position, kitchen_id, categories, title, time_minutes, difficulty,
  servings, diets, plate_colors, image
)
select
  r ->> 'id', n, r ->> 'kitchen_id',
  array(select jsonb_array_elements_text(r -> 'categories')),
  r -> 'title', (r ->> 'time_minutes')::integer, r ->> 'difficulty',
  (r ->> 'servings')::integer,
  array(select jsonb_array_elements_text(r -> 'diets')),
  array(select jsonb_array_elements_text(r -> 'plate_colors')),
  r ->> 'image'
from seed, jsonb_array_elements(data -> 'recipes') with ordinality as t (r, n)
on conflict (id) do update set
  position = excluded.position,
  kitchen_id = excluded.kitchen_id,
  categories = excluded.categories,
  title = excluded.title,
  time_minutes = excluded.time_minutes,
  difficulty = excluded.difficulty,
  servings = excluded.servings,
  diets = excluded.diets,
  plate_colors = excluded.plate_colors,
  image = excluded.image;

delete from public.optional_ingredients;

insert into public.optional_ingredients (recipe_id, ingredient_id)
select key, value from seed, jsonb_each_text(data -> 'optional_ingredients');

-- Lines and steps are replaced, so ones removed from the seed go away too.
delete from public.recipe_ingredients
using seed, jsonb_array_elements(data -> 'recipes') as r
where recipe_id = r ->> 'id';

insert into public.recipe_ingredients (
  recipe_id, ingredient_id, position, amount
)
select r ->> 'id', l ->> 'ingredient_id', n, (l ->> 'amount')::numeric
from seed,
  jsonb_array_elements(data -> 'recipes') as r,
  jsonb_array_elements(r -> 'ingredients') with ordinality as t (l, n);

delete from public.recipe_steps
using seed, jsonb_array_elements(data -> 'recipes') as r
where recipe_id = r ->> 'id';

insert into public.recipe_steps (
  recipe_id, step_number, tag, title, text, timer_seconds, ingredient_ids
)
select
  r ->> 'id', (s ->> 'step_number')::integer, s -> 'tag', s -> 'title',
  s -> 'text', (s ->> 'timer_seconds')::integer,
  array(select jsonb_array_elements_text(s -> 'ingredient_ids'))
from seed,
  jsonb_array_elements(data -> 'recipes') as r,
  jsonb_array_elements(r -> 'steps') as s;

commit;
''';
