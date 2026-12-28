# supabase

The database of Nush.

- `migrations/`: the tables and their access rules, one file per change, in
  order. Never change a file that has already run; add a new one.
- `seed.sql`: our recipes and ingredients. Made from `recipes.json` and
  `ingredients.json` in `assets/seed/` with `dart run tool/seed_to_sql.dart`.
  Don't change it by hand.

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

`recipe_feedback` holds what users send with "Rəy bildir". The app can only add
rows; read them in the dashboard, for example:

```sql
select created_at, recipe_id, kind, note from public.recipe_feedback
order by created_at desc;
```

`ingredient_requests` holds the names sent with "Siyahıda yoxdur?" in the
ingredient search. Also add only:

```sql
select created_at, name, language_code from public.ingredient_requests
order by created_at desc;
```

## Admin panel

The website's `/admin` page (`web/`). Only the accounts in `admins` can use
it: every `admin_*` function checks that. To add one, in the SQL editor:

```sql
insert into public.admins (user_id)
select id from auth.users where email = 'you@example.com';
```

Google must be allowed to send the sign-in back to the page: in the dashboard,
*Authentication → URL Configuration → Redirect URLs*, add
`https://<site address>/admin`.

## Website links

The switch `web_links` shows the links to our website in the app. Switch it on
only after the site is online (`web/README.md`).

## AI (`functions/food-ai`)

The app's one door to Gemini (Phase 10). It needs a signed-in user, the switch
of the feature and, while `plan_required` is `plus`, a Plus profile.

- **Key:** *Edge Functions > Secrets*, `GEMINI_API_KEY`, from a Google AI
  Studio project **without billing**. Then a used-up free quota only stops the
  feature and never costs money.
- **Limits:** 20 calls a user and 200 in all per day. The secrets
  `AI_USER_CAP` and `AI_TOTAL_CAP` change them, and `GEMINI_MODELS` the models
  (the first that answers wins). Google's own free limits are in
  [AI Studio](https://aistudio.google.com/rate-limit).
- **Before anyone but us uses it:** switch to the paid tier. Google may use
  what is sent to the free one, and doesn't allow it for users in the EEA,
  Switzerland and the UK.
- Photos are passed on and never saved or logged. When there is no answer, the
  function's log has the reason.
- **Tests:** `deno test` in `functions/food-ai`. **Deploy:**
  `supabase functions deploy food-ai`.

```sql
-- on for Plus users
update public.feature_flags set enabled = true
where key in ('plate_photo', 'fridge_photo');
-- how much it was used
select day, feature, sum(count) from public.usage_counters group by 1, 2;
```

## Accounts

`profiles` has one row per account, made when the user picks the `@name`. The
app may read its own row and write only `id` and `handle`; `plan` and
`trust_level` belong to the server. `delete_my_account()` deletes the caller's
account. The security advisor warns that signed-in users can call it: that is
on purpose.

`favorites`, `pantry_items`, `basket_recipes`, `basket_own_items`,
`meal_logs`, `meal_plans`, `daily_goals`, `own_meals` and `own_recipes` hold what a user keeps in the account. Everyone reads and writes
only their own rows, and deleting the account deletes them.

## Community

`follows` and `blocks` can't be read or written directly, not even one's own
rows. The app calls functions that give only what a user may see:
`public_profile`, `find_people`, `my_people`, `friend_recipes`, `follow`,
`unfollow`, `block`, `unblock`, `save_public_profile` and
`set_profile_photo`. `cooked_posts` (the photos of "I cooked it too", bucket
`cooked-photos`) works the same way, with `recipe_cooks`, `share_cooked`,
`remove_cooked` and `cooked_total`; `recipe_cooks` also answers without an
account, with the number only. The security advisor warns that signed-in users can call
them: that is on purpose. The bucket `avatars` opens only for signed-in
users, and only its owner can write into a folder. To switch everything off:
`update public.feature_flags set enabled = false where key = 'community';`

## Families

`families` and `family_members` can't be read directly either. The app calls
`my_family`, `create_family`, `family_code`, `family_by_code`, `join_family`,
`leave_family` and `remove_family_member`. A user is in one family at most,
of 20 people at most. The invite code works for 7 days, and stops working
when somebody leaves or is removed. Recipes with `visibility = 'family'` are
given only to members, and become private again for somebody who leaves.
They are part of the switch `community`.

### Reports

Three reports from different people hide a recipe or a profile until we look.
Look at least once a day while people share: Apple's rule 1.2 wants a timely
answer. In the SQL editor:

```sql
-- what waits; the photo is in Storage under the address in `photo`
-- (a cooked photo has the recipe id `cooked:<number>`)
select * from public.open_reports;
-- it is fine: show it again (an empty recipe id is the whole profile)
select public.close_reports('<author_id>', '<recipe_id>', true);
-- it stays hidden for good
select public.close_reports('<author_id>', '<recipe_id>', false);
```

Shared texts with a word from `blocked_words` are hidden by themselves. Add one
with `insert into public.blocked_words values ('word');`, in small letters, and
with `*` at the end to catch longer words that start with it. Recipes that are
already shared are checked again only when they change.

## Set up by hand

In the dashboard of `nush-dev`:

1. **Authentication > URL Configuration > Redirect URLs** (done 2026-12-20):
   add
   `nush://account`. Without it, links in emails and the Google page don't
   come back to the app.
2. **Email:** Supabase's own sender writes only to members of our Supabase
   team, a few emails an hour. Before anyone else tests, set up a free email
   service under **Authentication > Emails > SMTP Settings**.
3. **Google** (done 2026-12-20, project *Nush App* in Google Cloud): make the consent screen and an OAuth client of
   the type *Web application* with the redirect address
   `https://fppumxfikohudnzwkgge.supabase.co/auth/v1/callback`. Put its client
   id and secret into **Authentication > Sign In / Providers > Google**, then:
   `update public.feature_flags set enabled = true where key = 'google_sign_in';`
   The project is in *Testing*: only people listed under **Audience > Test
   users** can sign in, 100 at most. Before release, complete **Branding** and
   press **Publish app**.
4. **Apple (Phase 6):** needs the paid Apple account: a Services ID with the
   same redirect address, and a key. Its secret must be made again every 6
   months. The switch is `apple_sign_in`. Never offer Google on iPhones in the
   App Store before Apple works (App Store rule 4.8).

Keys never go here. They live in `env/dev.json`, which git ignores.

## The approval queue

New recipes wait in `recipe_queue` until the admin approves the recipe and then
its photo in the panel. The app can't read this table, so nothing in it is ever
shown to a user.

Approved recipes collect in the panel until the admin presses "Dərc et". The
panel then makes the `card` and `full` photos, uploads them and calls
`admin_publish` for each recipe. The photo's credit goes into `photo_credits`,
which the app reads with the recipe, so a photo is published only with its
author and a Creative Commons license. App versions from before this don't
show those credits. `optional_ingredients` of a payload are not published:
they need approval and belong in `optional_ingredients.dart`.

A photo from the admin's computer is uploaded to `catalog-photos/queue/`.
Our own photos (`photo.own`) need no license and no link. A recipe may also go
out with no photo (`photo.without`): the app shows its drawing of an empty
plate, and `admin_add_photo` adds a photo later. Looking for a real photo comes
first.

Add a recipe with SQL. `id` is the recipe's id, and `payload` holds:

- `recipe`: one recipe in the shape of `assets/seed/recipes.json`
- `new_ingredients`: ingredients the catalog lacks, in the shape of
  `assets/seed/ingredients.json`. Each needs `allergens`, even when empty.
- `photo`: `url`, `author`, `license`, `source_url`, `changes`, `ai_edited`.
  `url` is the picture exactly as the app will show it, `source_url` the
  original. The panel shows photos from `upload.wikimedia.org`,
  `live.staticflickr.com`, `pd.w.org` and `raw.githubusercontent.com` only.
- `new_kitchen`: `id`, `name` and `short_name`, when the catalog lacks the
  recipe's kitchen
- `source`: the recipe's `name`, `url` and `license`
- `optional_ingredients`: ids the dish can be cooked without (a proposal)

