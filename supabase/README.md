# supabase

The database of Nush.

- `migrations/`: the tables and their access rules, one file per change, in
  order. Never change a file that has already run; add a new one.
- `seed.sql`: our recipes. Made from `assets/seed/recipes.json` with
  `dart run tool/seed_to_sql.dart`. Don't change it by hand.

Keys never go here. They live in `env/dev.json`, which git ignores.
