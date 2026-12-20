# supabase

The database of Nush.

- `migrations/`: the tables and their access rules, one file per change, in
  order. Never change a file that has already run; add a new one.
- `seed.sql`: our recipes. Made from `assets/seed/recipes.json` with
  `dart run tool/seed_to_sql.dart`. Don't change it by hand.

The dish photos are in the public storage bucket `catalog-photos`, in the
folders `card` and `full`. `dart run tool/make_photos.dart` makes both in
`build/catalog-photos/`; upload them in the Supabase dashboard.
To replace a photo, upload the new one under the same name: the database raises
the recipe's `photo_version`, and every app loads the new photo by itself.

The app downloads the recipes again only when `catalog_version` grows. Changed
rows raise it by themselves, a new column doesn't. After adding one that the
app reads, run:
`update public.catalog_version set version = version + 1 where is_only;`

`feature_flags` switches features without a new app version. Each app asks for
it once per start. In the SQL editor, for example:

```sql
-- on for everyone with app version 1.4.0 or newer
update public.feature_flags
set enabled = true, plan_required = 'free', min_app_version = '1.4.0'
where key = 'ordering';
```

`plan_required = 'plus'` makes it a Plus feature, and `enabled = false` switches
it off. A new feature needs a value in `Feature` (`lib/core/flags/`) and a row
here, added with a migration.

Keys never go here. They live in `env/dev.json`, which git ignores.
