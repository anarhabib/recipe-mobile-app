# recipes / domain

What a recipe is, and the rules about it. Plain Dart: no Flutter UI, Supabase
or Hive. All logic here gets unit tests.

- `entities/`: the types, such as `Recipe`, `Kitchen` and `Ingredient`.
- `repositories/`: what the app can ask for, without saying how it is done.
- `services/`: calculations, such as scaling servings and adding up nutrition.
