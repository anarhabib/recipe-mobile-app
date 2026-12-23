-- Families: a small group that shares recipes only its members see (Phase 8,
-- "Family recipes" and the choice "Family" in "Who sees it").
--
-- A user is in one family at most. The owner invites with a code that works
-- for a week. As with following, the app never reads these tables itself: it
-- calls the functions below, which check who is asking.

create table public.families (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(btrim(name)) between 1 and 40),
  code text unique,
  code_until timestamptz,
  created_at timestamptz not null default now()
);

create table public.family_members (
  user_id uuid primary key references public.profiles (id) on delete cascade,
  family_id uuid not null references public.families (id) on delete cascade,
  is_owner boolean not null default false,
  joined_at timestamptz not null default now()
);

create index family_members_family_idx on public.family_members (family_id);

-- No policies on purpose: only the functions below touch them.
alter table public.families enable row level security;
alter table public.family_members enable row level security;
revoke all on public.families, public.family_members from anon, authenticated;

alter table public.own_recipes
  drop constraint own_recipes_visibility_check,
  add constraint own_recipes_visibility_check
    check (visibility in ('private', 'family', 'followers'));

create function public.family_of(p_user uuid)
returns uuid
language sql
stable
set search_path = ''
as $$
  select family_id from public.family_members where user_id = p_user;
$$;

-- A recipe for the family of somebody without one is private, so it can't
-- show up in a family they join later. It isn't refused: a refused row would
-- stop the sync of every other recipe on that phone. The name matters:
-- triggers run in the order of the alphabet, this one before
-- stamp_shared_recipe.
create function public.need_family_to_share()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if new.visibility = 'family'
    and public.family_of(new.user_id) is null
  then
    new.visibility := 'private';
  end if;

  return new;
end;
$$;

create trigger need_family_to_share
  before insert or update on public.own_recipes
  for each row execute function public.need_family_to_share();

-- However somebody leaves (by themselves, removed, or with their account):
-- their family recipes are private again, an owner is followed by the member
-- who is there the longest, and an empty family is gone.
create function public.after_family_member_left()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  perform 1 from public.families where id = old.family_id for update;

  update public.own_recipes set visibility = 'private'
  where user_id = old.user_id and visibility = 'family';

  if not exists (
    select 1 from public.family_members where family_id = old.family_id
  ) then
    delete from public.families where id = old.family_id;
  elsif old.is_owner then
    update public.family_members set is_owner = true
    where user_id = (
      select user_id from public.family_members
      where family_id = old.family_id
      order by joined_at, user_id
      limit 1
    );
  end if;

  -- Nobody comes back with the code they still have.
  update public.families set code = null, code_until = null
  where id = old.family_id;

  return null;
end;
$$;

create trigger after_family_member_left
  after delete on public.family_members
  for each row execute function public.after_family_member_left();

-- Like shared_recipes, for the author's family.
create view public.family_recipes with (security_invoker = true) as
  select * from public.own_recipes r
  where visibility = 'family'
    and not is_hidden
    and photo is not null
    and btrim(name) <> ''
    and jsonb_array_length(lines) > 0
    and jsonb_array_length(steps) > 0
    and not public.is_hidden_content(r.user_id, r.id);

revoke all on public.family_recipes from anon, authenticated;

-- The caller's family: one row for each member, the owner first, then who
-- joined first. No rows without a family. Somebody blocked or hidden is
-- there with only the @name.
create function public.my_family()
returns table (
  family_id uuid,
  family_name text,
  id uuid,
  handle text,
  display_name text,
  photo text,
  is_following boolean,
  is_owner boolean
)
language sql
stable
security definer
set search_path = ''
as $$
  select
    f.id, f.name, p.id, p.handle,
    case when seen.is_seen then p.display_name end,
    case when seen.is_seen then p.photo end,
    exists (
      select 1 from public.follows w
      where w.follower_id = (select auth.uid()) and w.followee_id = p.id
    ),
    m.is_owner
  from public.families f
  join public.family_members m on m.family_id = f.id
  join public.profiles p on p.id = m.user_id
  cross join lateral (
    select p.id = (select auth.uid()) or (
      not public.is_hidden_content(p.id, '')
      and not public.is_blocked_pair(p.id, (select auth.uid()))
    ) as is_seen
  ) seen
  where f.id = public.family_of((select auth.uid()))
  order by m.is_owner desc, m.joined_at, p.id;
$$;

create function public.create_family(p_name text)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  me constant uuid := (select auth.uid());
  new_id uuid;
begin
  if not exists (select 1 from public.profiles where id = me) then
    raise exception 'needs_handle';
  end if;

  if public.has_blocked_word(p_name) then
    raise exception 'bad_words';
  end if;

  if public.family_of(me) is not null then
    raise exception 'in_family';
  end if;

  insert into public.families (name) values (btrim(p_name))
  returning id into new_id;
  insert into public.family_members (user_id, family_id, is_owner)
  values (me, new_id, true);
end;
$$;

-- The code to invite with, only for the owner. It works for a week from the
-- last time it was asked for, and then there is a new one. Without letters
-- and digits that look alike.
create function public.family_code()
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  letters constant text := 'abcdefghjkmnpqrstuvwxyz23456789';
  bytes constant bytea := extensions.gen_random_bytes(10);
  fresh constant text := (
    select string_agg(
      substr(letters, 1 + get_byte(bytes, place) % length(letters), 1), ''
    )
    from generate_series(0, 9) place
  );
  given text;
begin
  update public.families f
  set code = case when f.code_until > now() then f.code else fresh end,
      code_until = now() + interval '7 days'
  from public.family_members m
  where m.family_id = f.id
    and m.user_id = (select auth.uid())
    and m.is_owner
  returning f.code into given;

  if given is null then raise exception 'not_owner'; end if;

  return given;
end;
$$;

-- What somebody with a code reads before they join. No row for a code that
-- is wrong or too old, and for a family whose owner blocked the caller.
create function public.family_by_code(p_code text)
returns table (name text, owner_handle text, member_count bigint)
language sql
stable
security definer
set search_path = ''
as $$
  select
    f.name, p.handle,
    (select count(*) from public.family_members c where c.family_id = f.id)
  from public.families f
  join public.family_members m on m.family_id = f.id and m.is_owner
  join public.profiles p on p.id = m.user_id
  where f.code = lower(btrim(p_code))
    and f.code_until > now()
    and not public.is_blocked_pair(p.id, (select auth.uid()));
$$;

create function public.join_family(p_code text)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  me constant uuid := (select auth.uid());
  found_id uuid;
begin
  if not exists (select 1 from public.profiles where id = me) then
    raise exception 'needs_handle';
  end if;

  if public.family_of(me) is not null then
    raise exception 'in_family';
  end if;

  -- One after the other, so two at once don't both take the last place.
  select f.id into found_id
  from public.families f
  where f.code = lower(btrim(p_code)) and f.code_until > now()
  for update;

  if found_id is null or exists (
    select 1 from public.family_members m
    where m.family_id = found_id
      and m.is_owner
      and public.is_blocked_pair(m.user_id, me)
  ) then
    raise exception 'no_such_code';
  end if;

  -- The same number is in FamilyRules.
  if (
    select count(*) from public.family_members where family_id = found_id
  ) >= 20 then
    raise exception 'family_full';
  end if;

  insert into public.family_members (user_id, family_id)
  values (me, found_id);
end;
$$;

create function public.leave_family()
returns void
language sql
security definer
set search_path = ''
as $$
  delete from public.family_members where user_id = (select auth.uid());
$$;

-- Only the owner can, and not themselves: they leave.
create function public.remove_family_member(p_user_id uuid)
returns void
language sql
security definer
set search_path = ''
as $$
  delete from public.family_members gone
  using public.family_members mine
  where mine.user_id = (select auth.uid())
    and mine.is_owner
    and gone.family_id = mine.family_id
    and gone.user_id = p_user_id
    and gone.user_id <> mine.user_id;
$$;

-- Whether a recipe is shared with this user: as a follower, or as family.
create function public.is_shared_with(
  p_user uuid, p_author uuid, p_recipe text
)
returns boolean
language sql
stable
set search_path = ''
as $$
  select not public.is_blocked_pair(p_user, p_author) and (
    exists (
      select 1
      from public.follows f
      join public.shared_recipes r on r.user_id = f.followee_id
      where f.follower_id = p_user
        and f.followee_id = p_author
        and r.id = p_recipe
    )
    or exists (
      select 1 from public.family_recipes r
      where r.user_id = p_author
        and r.id = p_recipe
        and p_user <> p_author
        and public.family_of(p_user) = public.family_of(p_author)
    )
  );
$$;

-- Whether somebody may open a recipe: one of ours, their own shared one, or
-- 'by:<author>:<id>' that is shared with them.
create or replace function public.sees_recipe(p_user uuid, p_recipe_id text)
returns boolean
language sql
stable
set search_path = ''
as $$
  select exists (select 1 from public.recipes where id = p_recipe_id)
    or exists (
      select 1
      from (
        select user_id, id from public.shared_recipes
        union all
        select user_id, id from public.family_recipes
      ) r
      where r.user_id = public.recipe_author_in(p_recipe_id)
        and p_recipe_id = 'by:' || r.user_id || ':' || r.id
        and (
          r.user_id = p_user
          or public.is_shared_with(p_user, r.user_id, r.id)
        )
        and not public.is_reported_by(p_user, r.user_id, r.id)
    );
$$;

create or replace function public.can_see_recipe_photo(p_path text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.own_recipes r
    where r.user_id = case
        when p_path ~ '^[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}/'
          then split_part(p_path, '/', 1)::uuid
      end
      and p_path = r.user_id || '/' || r.photo
      and public.is_shared_with((select auth.uid()), r.user_id, r.id)
      and not public.is_reported_by((select auth.uid()), r.user_id, r.id)
  );
$$;

-- Now also what the caller's family shares. 'visibility' tells the app which
-- is which. Each of the two has its own 200 newest, so many friends don't
-- push the family's recipes out.
create or replace function public.friend_recipes(p_keep text[] default '{}')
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
  with given as (
    select r.*
    from public.follows f
    join public.shared_recipes r on r.user_id = f.followee_id
    where f.follower_id = (select auth.uid())
    union all
    select r.*
    from public.family_members m
    join public.family_recipes r on r.user_id = m.user_id
    where m.family_id = public.family_of((select auth.uid()))
      and m.user_id <> (select auth.uid())
  ),
  visible as (
    select
      p.id as author_id, p.handle, p.display_name,
      p.photo as author_photo, r.shared_at,
      'by:' || r.user_id || ':' || r.id as recipe_id,
      row_number() over (
        partition by r.visibility order by r.shared_at desc, r.id
      ) as place,
      jsonb_build_object(
        'id', r.id, 'name', r.name, 'photo', r.photo,
        'kitchen_id', r.kitchen_id, 'category', r.category,
        'difficulty', r.difficulty, 'time_minutes', r.time_minutes,
        'servings', r.servings, 'lines', r.lines, 'steps', r.steps,
        'is_hidden', false, 'visibility', r.visibility
      ) as recipe
    from given r
    join public.profiles p on p.id = r.user_id
    where not public.is_blocked_pair((select auth.uid()), r.user_id)
      and not public.is_reported_by((select auth.uid()), r.user_id, r.id)
  )
  select author_id, handle, display_name, author_photo, shared_at, recipe
  from visible
  where place <= 200 or recipe_id = any (p_keep[1:1000])
  order by shared_at desc, recipe_id;
$$;

-- The same as before, but the family can report a recipe too.
create or replace function public.is_reportable(
  p_user uuid, p_author uuid, p_recipe text
)
returns boolean
language sql
stable
set search_path = ''
as $$
  select case
    when p_recipe = '' then true
    when p_recipe ~ '^cooked:[0-9]{1,18}$' then
      public.sees_cooked_post(p_user, substr(p_recipe, 8)::bigint)
      and exists (
        select 1 from public.cooked_posts
        where id = substr(p_recipe, 8)::bigint and user_id = p_author
      )
    else public.is_shared_with(p_user, p_author, p_recipe)
  end;
$$;

revoke all on function
  public.family_of(uuid),
  public.need_family_to_share(),
  public.after_family_member_left(),
  public.is_shared_with(uuid, uuid, text),
  public.my_family(),
  public.create_family(text),
  public.family_code(),
  public.family_by_code(text),
  public.join_family(text),
  public.leave_family(),
  public.remove_family_member(uuid)
from public, anon, authenticated;

-- Only for signed-in users. The security advisor warns about each of these:
-- that is on purpose, because every one checks who is asking.
grant execute on function
  public.my_family(),
  public.create_family(text),
  public.family_code(),
  public.family_by_code(text),
  public.join_family(text),
  public.leave_family(),
  public.remove_family_member(uuid)
to authenticated;
