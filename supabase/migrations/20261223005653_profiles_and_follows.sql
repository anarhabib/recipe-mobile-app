-- Public profiles, following, blocking, and own recipes that followers see
-- (Phase 8, "Profile and follow" and the first half of "Who sees it").
--
-- The app never reads another user's rows itself. It calls the functions
-- below, which give only what may be shown: a name, never a plan or an
-- email. `profiles`, `own_recipes` and their rules stay as they were, so
-- older versions of the app go on unchanged.

-- What a user may tell about themselves. Null shows only the @name.
alter table public.profiles
  add column display_name text
    check (char_length(display_name) between 1 and 40),
  add column bio text check (char_length(bio) between 1 and 160),
  -- The file name in the bucket `avatars`, in the folder with the user's id.
  add column photo text check (photo ~ '^[a-z0-9]{1,40}\.jpg$');

-- Private unless the author says otherwise. "Everyone" comes later, with
-- the food check.
alter table public.own_recipes
  add column visibility text not null default 'private'
    check (visibility in ('private', 'followers')),
  add column shared_at timestamptz;

-- The server says when a recipe was shared: a phone's clock can be wrong.
create function public.stamp_shared_recipe()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if new.visibility = 'private' then
    new.shared_at := null;
  elsif tg_op = 'INSERT' or old.visibility = 'private' then
    new.shared_at := now();
  else
    new.shared_at := old.shared_at;
  end if;

  return new;
end;
$$;

create trigger stamp_shared_recipe
  before insert or update on public.own_recipes
  for each row execute function public.stamp_shared_recipe();

create table public.follows (
  follower_id uuid not null references public.profiles (id) on delete cascade,
  followee_id uuid not null references public.profiles (id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (follower_id, followee_id),
  check (follower_id <> followee_id)
);

create index follows_followee_idx on public.follows (followee_id);

create table public.blocks (
  blocker_id uuid not null references public.profiles (id) on delete cascade,
  blocked_id uuid not null references public.profiles (id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (blocker_id, blocked_id),
  check (blocker_id <> blocked_id)
);

create index blocks_blocked_idx on public.blocks (blocked_id);

-- No policies on purpose: only the functions below touch them.
alter table public.follows enable row level security;
alter table public.blocks enable row level security;
revoke all on public.follows, public.blocks from anon, authenticated;

-- The recipes that followers may see. One without a photo or a step isn't
-- finished, and a deleted one is only hidden.
create view public.shared_recipes with (security_invoker = true) as
  select * from public.own_recipes
  where visibility = 'followers'
    and not is_hidden
    and photo is not null
    and btrim(name) <> ''
    and jsonb_array_length(lines) > 0
    and jsonb_array_length(steps) > 0;

revoke all on public.shared_recipes from anon, authenticated;

-- Whether one of the two has blocked the other.
create function public.is_blocked_pair(p_one uuid, p_other uuid)
returns boolean
language sql
stable
set search_path = ''
as $$
  select exists (
    select 1 from public.blocks
    where (blocker_id = p_one and blocked_id = p_other)
       or (blocker_id = p_other and blocked_id = p_one)
  );
$$;

revoke all on function public.is_blocked_pair(uuid, uuid)
  from public, anon, authenticated;

-- Public, because anyone may see a profile. The names of the files can't be
-- guessed, and the app can't list the folder of somebody else.
insert into storage.buckets (
  id, name, public, file_size_limit, allowed_mime_types
)
values ('avatars', 'avatars', true, 524288, array['image/jpeg']);

create policy "Users see their own avatar files"
  on storage.objects for select to authenticated
  using (
    bucket_id = 'avatars'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );

create policy "Users add their own avatar"
  on storage.objects for insert to authenticated
  with check (
    bucket_id = 'avatars'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );

create policy "Users delete their own avatar"
  on storage.objects for delete to authenticated
  using (
    bucket_id = 'avatars'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );

-- Null takes the photo away.
create function public.set_profile_photo(p_photo text)
returns void
language sql
security definer
set search_path = ''
as $$
  update public.profiles set photo = p_photo
  where id = (select auth.uid());
$$;

create function public.save_public_profile(p_display_name text, p_bio text)
returns void
language sql
security definer
set search_path = ''
as $$
  update public.profiles
  set display_name = nullif(btrim(p_display_name), ''),
      bio = nullif(btrim(p_bio), '')
  where id = (select auth.uid());
$$;

-- One profile by its @name. No row for a name that doesn't exist and for
-- someone who is blocked or has blocked the caller: both look the same.
create function public.public_profile(p_handle text)
returns table (
  id uuid,
  handle text,
  display_name text,
  bio text,
  photo text,
  is_following boolean,
  recipe_count bigint,
  follower_count bigint,
  following_count bigint
)
language sql
stable
security definer
set search_path = ''
as $$
  select
    p.id, p.handle, p.display_name, p.bio, p.photo,
    exists (
      select 1 from public.follows f
      where f.follower_id = (select auth.uid()) and f.followee_id = p.id
    ),
    (select count(*) from public.shared_recipes r where r.user_id = p.id),
    (select count(*) from public.follows f where f.followee_id = p.id),
    (select count(*) from public.follows f where f.follower_id = p.id)
  from public.profiles p
  where p.handle = lower(p_handle)
    and not public.is_blocked_pair(p.id, (select auth.uid()));
$$;

-- People whose @name starts with the text, or whose name has it.
create function public.find_people(p_query text)
returns table (
  id uuid, handle text, display_name text, photo text, is_following boolean
)
language sql
stable
security definer
set search_path = ''
as $$
  select
    p.id, p.handle, p.display_name, p.photo,
    exists (
      select 1 from public.follows f
      where f.follower_id = (select auth.uid()) and f.followee_id = p.id
    )
  from public.profiles p
  where char_length(btrim(p_query)) between 2 and 40
    and p.id <> (select auth.uid())
    and (
      starts_with(p.handle, lower(btrim(p_query)))
      or strpos(lower(p.display_name), lower(btrim(p_query))) > 0
    )
    and not public.is_blocked_pair(p.id, (select auth.uid()))
  order by p.handle = lower(btrim(p_query)) desc, p.handle
  limit 20;
$$;

-- The caller's own lists: 'following', 'followers' or 'blocked'. Nobody can
-- read those of somebody else.
create function public.my_people(p_list text)
returns table (
  id uuid, handle text, display_name text, photo text, is_following boolean
)
language sql
stable
security definer
set search_path = ''
as $$
  select
    p.id, p.handle, p.display_name, p.photo,
    exists (
      select 1 from public.follows f
      where f.follower_id = (select auth.uid()) and f.followee_id = p.id
    )
  from (
    select followee_id as person_id, created_at from public.follows
    where p_list = 'following' and follower_id = (select auth.uid())
    union all
    select follower_id, created_at from public.follows
    where p_list = 'followers' and followee_id = (select auth.uid())
    union all
    select blocked_id, created_at from public.blocks
    where p_list = 'blocked' and blocker_id = (select auth.uid())
  ) listed
  join public.profiles p on p.id = listed.person_id
  order by listed.created_at desc
  limit 1000;
$$;

create function public.follow(p_user_id uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  me constant uuid := (select auth.uid());
begin
  if not exists (select 1 from public.profiles where id = me) then
    raise exception 'needs_handle';
  end if;

  if not exists (select 1 from public.profiles where id = p_user_id)
    or public.is_blocked_pair(me, p_user_id)
  then
    raise exception 'no_such_user';
  end if;

  -- Far more than a person follows, and a stop for a script.
  if (select count(*) from public.follows where follower_id = me) >= 1000 then
    raise exception 'too_many';
  end if;

  insert into public.follows (follower_id, followee_id)
  values (me, p_user_id)
  on conflict do nothing;
end;
$$;

create function public.unfollow(p_user_id uuid)
returns void
language sql
security definer
set search_path = ''
as $$
  delete from public.follows
  where follower_id = (select auth.uid()) and followee_id = p_user_id;
$$;

-- Neither follows the other any more, and neither finds the other.
create function public.block(p_user_id uuid)
returns void
language sql
security definer
set search_path = ''
as $$
  insert into public.blocks (blocker_id, blocked_id)
  values ((select auth.uid()), p_user_id)
  on conflict do nothing;

  delete from public.follows
  where (follower_id = (select auth.uid()) and followee_id = p_user_id)
     or (follower_id = p_user_id and followee_id = (select auth.uid()));
$$;

create function public.unblock(p_user_id uuid)
returns void
language sql
security definer
set search_path = ''
as $$
  delete from public.blocks
  where blocker_id = (select auth.uid()) and blocked_id = p_user_id;
$$;

-- What the people the caller follows have shared, the newest first: the 200
-- newest, and the ones in p_keep, which the caller has saved, cooked or put
-- into the basket ('by:' || author || ':' || id). A recipe that is missing
-- here is no longer shared with them.
create function public.friend_recipes(p_keep text[] default '{}')
returns table (
  author_id uuid,
  handle text,
  display_name text,
  author_photo text,
  shared_at timestamptz,
  recipe jsonb
)
language sql
stable
security definer
set search_path = ''
as $$
  with visible as (
    select
      p.id as author_id, p.handle, p.display_name,
      p.photo as author_photo, r.shared_at,
      'by:' || r.user_id || ':' || r.id as recipe_id,
      row_number() over (order by r.shared_at desc, r.id) as place,
      jsonb_build_object(
        'id', r.id, 'name', r.name, 'photo', r.photo,
        'kitchen_id', r.kitchen_id, 'category', r.category,
        'difficulty', r.difficulty, 'time_minutes', r.time_minutes,
        'servings', r.servings, 'lines', r.lines, 'steps', r.steps,
        'is_hidden', false, 'visibility', r.visibility
      ) as recipe
    from public.follows f
    join public.profiles p on p.id = f.followee_id
    join public.shared_recipes r on r.user_id = f.followee_id
    where f.follower_id = (select auth.uid())
      and not public.is_blocked_pair(f.follower_id, f.followee_id)
  )
  select author_id, handle, display_name, author_photo, shared_at, recipe
  from visible
  where place <= 200 or recipe_id = any (p_keep[1:1000])
  order by place;
$$;

-- Whether the caller follows the author of the photo at '<author>/<file>'
-- and its recipe is shared.
create function public.can_see_recipe_photo(p_path text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from public.follows f
    join public.shared_recipes r on r.user_id = f.followee_id
    where f.follower_id = (select auth.uid())
      and p_path = r.user_id || '/' || r.photo
      and not public.is_blocked_pair(f.follower_id, f.followee_id)
  );
$$;

create policy "Followers see the photos of shared recipes"
  on storage.objects for select to authenticated
  using (
    bucket_id = 'recipe-photos' and public.can_see_recipe_photo(name)
  );

-- Only for signed-in users. The security advisor warns about each of these:
-- that is on purpose, because every one checks who is asking.
revoke all on function
  public.set_profile_photo(text),
  public.save_public_profile(text, text),
  public.public_profile(text),
  public.find_people(text),
  public.my_people(text),
  public.follow(uuid),
  public.unfollow(uuid),
  public.block(uuid),
  public.unblock(uuid),
  public.friend_recipes(text[]),
  public.can_see_recipe_photo(text)
from public, anon;

grant execute on function
  public.set_profile_photo(text),
  public.save_public_profile(text, text),
  public.public_profile(text),
  public.find_people(text),
  public.my_people(text),
  public.follow(uuid),
  public.unfollow(uuid),
  public.block(uuid),
  public.unblock(uuid),
  public.friend_recipes(text[]),
  public.can_see_recipe_photo(text)
to authenticated;

revoke all on function public.stamp_shared_recipe()
  from public, anon, authenticated;

-- Reporting and the food check aren't built yet. Before strangers use the
-- app, both must be there, or this must be off.
insert into public.feature_flags (key, enabled)
values ('community', true)
on conflict (key) do nothing;
