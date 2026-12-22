-- The recipes users write themselves (Phase 8, "My recipes"). For now only
-- the author can see them.
--
-- They have a table of their own and don't go into `recipes`: every phone
-- downloads that table whole, also with older versions of the app. Only what
-- a recipe is made of is kept. The app works out the calories, so no number
-- is stored here.
--
-- Other tables point to one with recipe_id = 'my:' || id. Older versions of
-- the app find no such recipe and leave it out.
--
-- `lines` is a JSON list of {"ingredient_id": text, "amount": number} and
-- `steps` one of {"text": text, "timer_minutes": number or null}. An
-- unfinished recipe is saved too, so most things may be empty. The limits
-- are wide on purpose: the app has its own, which may change.

create table public.own_recipes (
  user_id uuid not null references auth.users (id) on delete cascade,
  id text not null check (char_length(id) between 1 and 40),
  name text not null check (char_length(name) <= 200),
  photo text check (char_length(photo) <= 100),
  kitchen_id text not null check (char_length(kitchen_id) <= 40),
  category text check (char_length(category) <= 40),
  difficulty text not null check (char_length(difficulty) <= 40),
  time_minutes integer not null check (time_minutes between 1 and 10000),
  servings integer not null check (servings between 1 and 100),
  lines jsonb not null default '[]'::jsonb
    check (jsonb_typeof(lines) = 'array' and jsonb_array_length(lines) <= 200),
  steps jsonb not null default '[]'::jsonb
    check (jsonb_typeof(steps) = 'array' and jsonb_array_length(steps) <= 100
      and octet_length(steps::text) <= 200000),
  is_hidden boolean not null default false,
  seq bigint generated always as identity,
  added_at timestamptz not null default now(),
  primary key (user_id, id)
);

alter table public.own_recipes enable row level security;

create policy "Users keep their own recipes"
  on public.own_recipes for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

revoke all on public.own_recipes from anon, authenticated;
grant select, insert, update, delete on public.own_recipes to authenticated;

-- Their photos, at <user id>/<file>. Not public: a photo opens only for the
-- user in whose folder it is.
insert into storage.buckets (
  id, name, public, file_size_limit, allowed_mime_types
)
values (
  'recipe-photos', 'recipe-photos', false, 1048576, array['image/jpeg']
);

create policy "Users see their own recipe photos"
  on storage.objects for select to authenticated
  using (
    bucket_id = 'recipe-photos'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );

create policy "Users add their own recipe photos"
  on storage.objects for insert to authenticated
  with check (
    bucket_id = 'recipe-photos'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );

create policy "Users delete their own recipe photos"
  on storage.objects for delete to authenticated
  using (
    bucket_id = 'recipe-photos'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );
