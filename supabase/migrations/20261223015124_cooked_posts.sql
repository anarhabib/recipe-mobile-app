-- "I cooked it too" (Phase 8): a photo of the dish somebody cooked, under
-- the recipe, and how many people cooked it.
--
-- Everyone may know the number. A photo is only for the people who follow
-- the one who took it: nothing finds nudity by itself yet, so photos can't
-- be for everyone (docs/ARCHITECTURE.md §13).

-- One row per person and recipe, so the number counts people. A new photo
-- takes the place of the old one, and what was hidden stays hidden.
create table public.cooked_posts (
  id bigint generated always as identity primary key,
  user_id uuid not null references public.profiles (id) on delete cascade,
  -- One of ours, such as 'shah-plov', or 'by:' || author || ':' || id.
  recipe_id text not null check (char_length(recipe_id) between 1 and 80),
  -- Who wrote the recipe. Null for ours.
  recipe_author_id uuid references public.profiles (id) on delete cascade,
  -- The file in the bucket `cooked-photos`, in the folder with the user's
  -- id. Null once the user took it back after somebody reported it.
  photo text check (photo ~ '^[a-z0-9]{1,40}\.jpg$'),
  cooked_at timestamptz not null default now(),
  unique (user_id, recipe_id)
);

create index cooked_posts_recipe_idx on public.cooked_posts (recipe_id);
create index cooked_posts_author_idx
  on public.cooked_posts (recipe_author_id);

-- No policies on purpose: only the functions below touch it.
alter table public.cooked_posts enable row level security;
revoke all on public.cooked_posts from anon, authenticated;

-- In `reports` and `hidden_content` a cooked photo is 'cooked:' || its id.
create view public.shown_cooked_posts with (security_invoker = true) as
  select * from public.cooked_posts c
  where photo is not null
    and not public.is_hidden_content(c.user_id, 'cooked:' || c.id);

revoke all on public.shown_cooked_posts from anon, authenticated;

-- The author inside a recipe's id, or null for one of ours.
create function public.recipe_author_in(p_recipe_id text)
returns uuid
language sql
immutable
set search_path = ''
as $$
  select case
    when p_recipe_id ~ '^by:[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}:'
    then substr(p_recipe_id, 4, 36)::uuid
  end;
$$;

-- Whether somebody can open a recipe now: every one of ours, their own
-- shared ones, and those of the people they follow.
create function public.sees_recipe(p_user uuid, p_recipe_id text)
returns boolean
language sql
stable
set search_path = ''
as $$
  select exists (select 1 from public.recipes where id = p_recipe_id)
    or exists (
      select 1 from public.shared_recipes r
      where r.user_id = public.recipe_author_in(p_recipe_id)
        and p_recipe_id = 'by:' || r.user_id || ':' || r.id
        and (
          r.user_id = p_user
          or exists (
            select 1 from public.follows f
            where f.follower_id = p_user and f.followee_id = r.user_id
          )
        )
        and not public.is_blocked_pair(p_user, r.user_id)
        and not public.is_reported_by(p_user, r.user_id, r.id)
    );
$$;

-- Whether somebody sees the photo of a person they follow.
create function public.sees_cooked_post(p_user uuid, p_post_id bigint)
returns boolean
language sql
stable
set search_path = ''
as $$
  select exists (
    select 1
    from public.shown_cooked_posts c
    join public.follows f
      on f.followee_id = c.user_id and f.follower_id = p_user
    where c.id = p_post_id
      and not public.is_blocked_pair(p_user, c.user_id)
      and not public.is_reported_by(p_user, c.user_id, 'cooked:' || c.id)
      and public.sees_recipe(p_user, c.recipe_id)
  );
$$;

-- How many people cooked a recipe, and the photos the caller may see: their
-- own first, then the newest. 'my:' || id is a recipe of the caller. Also
-- without an account, and then there is only the number.
create function public.recipe_cooks(p_recipe_id text)
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  with asked as (
    select
      (select auth.uid()) as me,
      case
        when p_recipe_id like 'my:%'
        then 'by:' || (select auth.uid()) || ':' || substr(p_recipe_id, 4)
        else p_recipe_id
      end as recipe_id
  ),
  recipe as (
    select me, recipe_id from asked
    where public.sees_recipe(me, recipe_id)
  ),
  visible as (
    select c.*, c.user_id = recipe.me as is_mine
    from public.cooked_posts c
    join recipe on recipe.recipe_id = c.recipe_id
    where (c.user_id = recipe.me and c.photo is not null)
      or public.sees_cooked_post(recipe.me, c.id)
    order by is_mine desc, c.cooked_at desc
    limit 60
  )
  select jsonb_build_object(
    'count', (
      select count(*) from public.shown_cooked_posts c
      join recipe on recipe.recipe_id = c.recipe_id
    ),
    'posts', coalesce((
      select jsonb_agg(
        jsonb_build_object(
          'id', v.id, 'user_id', v.user_id, 'handle', p.handle,
          'display_name', p.display_name, 'author_photo', p.photo,
          'photo', v.photo, 'cooked_at', v.cooked_at, 'is_mine', v.is_mine
        )
        order by v.is_mine desc, v.cooked_at desc
      )
      from visible v
      join public.profiles p on p.id = v.user_id
    ), '[]'::jsonb)
  );
$$;

-- Shows the caller's photo, which is already in the bucket, under a recipe
-- of somebody else. Gives the file it took the place of, or null.
create function public.share_cooked(p_recipe_id text, p_photo text)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  me constant uuid := (select auth.uid());
  author constant uuid := public.recipe_author_in(p_recipe_id);
  old_photo text;
begin
  -- One after the other, so two at once can't lose a file.
  perform 1 from public.profiles where id = me for update;

  if not found then
    raise exception 'needs_handle';
  end if;

  if p_photo is null
    or author = me
    or not public.sees_recipe(me, p_recipe_id)
  then
    raise exception 'not_there';
  end if;

  if (
    select count(*) from public.cooked_posts
    where user_id = me and cooked_at > now() - interval '1 day'
  ) >= 20 then
    raise exception 'too_many';
  end if;

  select photo into old_photo from public.cooked_posts
  where user_id = me and recipe_id = p_recipe_id;

  insert into public.cooked_posts (
    user_id, recipe_id, recipe_author_id, photo
  )
  values (me, p_recipe_id, author, p_photo)
  on conflict (user_id, recipe_id)
    do update set photo = excluded.photo, cooked_at = now();

  return old_photo;
end;
$$;

-- Takes the caller's photo back and gives its file. The row stays without a
-- photo when somebody reported it: otherwise sharing again would show a
-- hidden one as new.
create function public.remove_cooked(p_post_id bigint)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  me constant uuid := (select auth.uid());
  old_photo text;
begin
  select photo into old_photo from public.cooked_posts
  where id = p_post_id and user_id = me
  for update;

  if exists (
    select 1 from public.reports
    where author_id = me and recipe_id = 'cooked:' || p_post_id
  ) then
    update public.cooked_posts set photo = null
    where id = p_post_id and user_id = me;
  else
    delete from public.cooked_posts where id = p_post_id and user_id = me;
  end if;

  return old_photo;
end;
$$;

-- How often others cooked the shared recipes of somebody, for their
-- profile.
create function public.cooked_total(p_user_id uuid)
returns bigint
language sql
stable
security definer
set search_path = ''
as $$
  select count(*)
  from public.shown_cooked_posts c
  join public.shared_recipes r
    on r.user_id = c.recipe_author_id
    and c.recipe_id = 'by:' || r.user_id || ':' || r.id
  where c.recipe_author_id = p_user_id
    and not public.is_blocked_pair(p_user_id, (select auth.uid()));
$$;

-- What may be reported: a profile, a recipe or a cooked photo the caller
-- can see.
create function public.is_reportable(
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
    else exists (
      select 1
      from public.follows f
      join public.shared_recipes r on r.user_id = f.followee_id
      where f.follower_id = p_user
        and r.user_id = p_author
        and r.id = p_recipe
    )
  end;
$$;

-- The same as before, but what may be reported is asked above.
create or replace function public.report(
  p_author_id uuid, p_recipe_id text, p_reason text, p_note text
)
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

  -- One after the other, so two reports at once are both counted.
  perform 1 from public.profiles where id = p_author_id for update;

  if not found
    or p_author_id = me
    or not public.is_reportable(me, p_author_id, p_recipe_id)
  then
    raise exception 'not_there';
  end if;

  if (
    select count(*) from public.reports
    where reporter_id = me and created_at > now() - interval '1 day'
  ) >= 20 then
    raise exception 'too_many';
  end if;

  insert into public.reports (
    reporter_id, author_id, recipe_id, reason, note
  )
  values (
    me, p_author_id, p_recipe_id, p_reason,
    nullif(btrim(left(p_note, 500)), '')
  )
  on conflict do nothing;

  if p_recipe_id = '' then perform public.block(p_author_id); end if;

  -- The same number is in docs/ARCHITECTURE.md §13.
  if (
    select count(*) from public.reports
    where author_id = p_author_id
      and recipe_id = p_recipe_id
      and handled_at is null
  ) >= 3 then
    insert into public.hidden_content (author_id, recipe_id, reason)
    values (p_author_id, p_recipe_id, 'reports')
    on conflict (author_id, recipe_id) do update set reason = 'reports'
    where hidden_content.reason = 'words';
  end if;
end;
$$;

-- With the cooked photos. Their title is the recipe's id.
create or replace view public.open_reports with (security_invoker = true) as
  select
    r.author_id, p.handle, r.recipe_id,
    coalesce(o.name, c.recipe_id, p.display_name) as title,
    case
      when r.recipe_id = '' then 'avatars/' || p.id || '/' || p.photo
      when c.id is not null then 'cooked-photos/' || p.id || '/' || c.photo
      else 'recipe-photos/' || p.id || '/' || o.photo
    end as photo,
    count(*) as people,
    array_agg(distinct r.reason) as reasons,
    array_agg(r.note) filter (where r.note is not null) as notes,
    h.reason as hidden_because,
    min(r.created_at) as first_at
  from public.reports r
  join public.profiles p on p.id = r.author_id
  left join public.own_recipes o
    on o.user_id = r.author_id and o.id = r.recipe_id
  left join public.cooked_posts c
    on c.user_id = r.author_id and 'cooked:' || c.id = r.recipe_id
  left join public.hidden_content h
    on h.author_id = r.author_id and h.recipe_id = r.recipe_id
  where r.handled_at is null
  group by
    r.author_id, p.id, r.recipe_id, o.name, o.photo,
    c.id, c.recipe_id, c.photo, h.reason
  order by people desc, first_at;

revoke all on public.open_reports from anon, authenticated;

-- The photos, at <user id>/<file>. Not public.
insert into storage.buckets (
  id, name, public, file_size_limit, allowed_mime_types
)
values (
  'cooked-photos', 'cooked-photos', false, 1048576, array['image/jpeg']
);

create function public.can_see_cooked_photo(p_path text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.cooked_posts c
    where c.photo = split_part(p_path, '/', 2)
      and p_path = c.user_id || '/' || c.photo
      and public.sees_cooked_post((select auth.uid()), c.id)
  );
$$;

create policy "Users see their own cooked photos"
  on storage.objects for select to authenticated
  using (
    bucket_id = 'cooked-photos'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );

create policy "Followers see cooked photos"
  on storage.objects for select to authenticated
  using (
    bucket_id = 'cooked-photos' and public.can_see_cooked_photo(name)
  );

create policy "Users add their own cooked photos"
  on storage.objects for insert to authenticated
  with check (
    bucket_id = 'cooked-photos'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );

create policy "Users delete their own cooked photos"
  on storage.objects for delete to authenticated
  using (
    bucket_id = 'cooked-photos'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );

revoke all on function
  public.recipe_author_in(text),
  public.sees_recipe(uuid, text),
  public.sees_cooked_post(uuid, bigint),
  public.is_reportable(uuid, uuid, text),
  public.recipe_cooks(text),
  public.share_cooked(text, text),
  public.remove_cooked(bigint),
  public.cooked_total(uuid),
  public.can_see_cooked_photo(text)
from public, anon, authenticated;

-- The security advisor warns about each of these: that is on purpose,
-- because every one checks who is asking.
grant execute on function
  public.share_cooked(text, text),
  public.remove_cooked(bigint),
  public.cooked_total(uuid),
  public.can_see_cooked_photo(text)
to authenticated;

-- The number is for everyone, also without an account.
grant execute on function public.recipe_cooks(text) to anon, authenticated;
