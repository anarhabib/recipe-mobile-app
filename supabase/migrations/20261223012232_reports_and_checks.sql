-- Reports, hiding, a check of words, and profile photos that only users of
-- the app can open (Phase 8, "Report and auto-hide" and a part of the
-- "Food-only check").
--
-- The tables and functions that older versions of the app use keep their
-- shape: they only give fewer rows.

-- Words nobody may show to others. Each is written in small letters. One
-- that ends in * also counts at the start of a longer word. Never add one
-- that a recipe needs, such as "götür", "shitake" or "spotted dick".
create table public.blocked_words (word text primary key);

insert into public.blocked_words (word) values
  -- Azerbaijani, with plain letters: ə is e, ı is i, ş is s.
  ('sik'), ('sikim*'), ('sikis*'), ('sikdi*'), ('sikti*'), ('sikey*'),
  ('sikerem*'), ('sikenin*'), ('göt'), ('gotver*'), ('qehbe*'), ('qehpe*'),
  ('fahise*'), ('ogras*'), ('gicdilla*'), ('gijdilla*'), ('dalbayob*'),
  -- Russian, also in Latin letters.
  ('хуй*'), ('хуе*'), ('хуя*'), ('пизд*'), ('ебат*'), ('ебан*'), ('ебал*'),
  ('ебл*'), ('бля'), ('блят*'), ('бляд*'), ('сука'), ('суки'), ('мудак*'),
  ('пидор*'), ('шлюх*'), ('гандон*'), ('долбоеб*'), ('порно*'), ('blyad*'),
  ('blyat*'), ('pizdec*'), ('pidor*'),
  -- English.
  ('fuck*'), ('motherfuck*'), ('shit'), ('bullshit'), ('cunt*'), ('bitch*'),
  ('whore*'), ('slut*'), ('nigger*'), ('faggot'), ('pussy'), ('porn*'),
  ('dildo*'), ('hitler*');

-- What others don't see any more. The recipe id '' means the whole profile.
create table public.hidden_content (
  author_id uuid not null references auth.users (id) on delete cascade,
  recipe_id text not null default '',
  -- 'words': a blocked word, until the author changes it. 'reports': three
  -- people reported it, until we look. 'removed': we looked and agreed.
  reason text not null check (reason in ('words', 'reports', 'removed')),
  created_at timestamptz not null default now(),
  primary key (author_id, recipe_id)
);

create table public.reports (
  id bigint generated always as identity primary key,
  reporter_id uuid not null references public.profiles (id) on delete cascade,
  author_id uuid not null references public.profiles (id) on delete cascade,
  recipe_id text not null default '' check (char_length(recipe_id) <= 40),
  reason text not null check (
    reason in ('not_food', 'offensive', 'spam', 'stolen_photo')
  ),
  note text check (char_length(note) between 1 and 500),
  created_at timestamptz not null default now(),
  -- When we looked at it. Then it no longer counts to the three.
  handled_at timestamptz,
  unique (reporter_id, author_id, recipe_id),
  check (reporter_id <> author_id)
);

create index reports_target_idx on public.reports (author_id, recipe_id);

-- No policies on purpose: only the functions below touch them.
alter table public.blocked_words enable row level security;
alter table public.hidden_content enable row level security;
alter table public.reports enable row level security;
revoke all on public.blocked_words, public.hidden_content, public.reports
  from anon, authenticated;

-- Whether a text has a blocked word, also when it is written with plain
-- letters. It looks at whole words, so parts of good ones don't count.
create function public.has_blocked_word(p_text text)
returns boolean
language sql
stable
set search_path = ''
as $$
  with written as (
    -- The small form of İ has a loose dot (U+0307).
    select replace(lower(coalesce(p_text, '')), U&'\0307', '') as whole
  ),
  words as (
    select regexp_split_to_table(whole, '[^[:alpha:]]+') as word from written
    union
    select regexp_split_to_table(
      translate(whole, 'əıöüçşğё', 'eioucsge'), '[^[:alpha:]]+'
    )
    from written
  )
  select exists (
    select 1
    from words w
    join public.blocked_words b
      on w.word = b.word
      or (b.word like '%*' and starts_with(w.word, rtrim(b.word, '*')))
  );
$$;

create function public.is_hidden_content(p_author uuid, p_recipe text)
returns boolean
language sql
stable
set search_path = ''
as $$
  select exists (
    select 1 from public.hidden_content
    where author_id = p_author and recipe_id in ('', p_recipe)
  );
$$;

create function public.is_reported_by(
  p_reporter uuid, p_author uuid, p_recipe text
)
returns boolean
language sql
stable
set search_path = ''
as $$
  select exists (
    select 1 from public.reports
    where reporter_id = p_reporter
      and author_id = p_author
      and recipe_id = p_recipe
  );
$$;

-- A shared recipe with a blocked word is hidden, not refused: a refused row
-- would stop the sync of every other recipe on that phone.
create function public.check_recipe_words()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  is_bad constant boolean := new.visibility <> 'private'
    and public.has_blocked_word(
      new.name || ' ' || coalesce((
        select string_agg(step ->> 'text', ' ')
        from jsonb_array_elements(new.steps) step
      ), '')
    );
begin
  if is_bad then
    insert into public.hidden_content (author_id, recipe_id, reason)
    values (new.user_id, new.id, 'words')
    on conflict do nothing;
  else
    delete from public.hidden_content
    where author_id = new.user_id
      and recipe_id = new.id
      and reason = 'words';
  end if;

  return null;
end;
$$;

create trigger check_recipe_words
  after insert or update on public.own_recipes
  for each row execute function public.check_recipe_words();

-- The app shows a broken check as "this name is taken".
create function public.check_handle_words()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if public.has_blocked_word(new.handle) then
    raise exception 'bad_words' using errcode = 'check_violation';
  end if;

  return new;
end;
$$;

create trigger check_handle_words
  before insert on public.profiles
  for each row execute function public.check_handle_words();

create or replace view public.shared_recipes with (security_invoker = true) as
  select * from public.own_recipes r
  where visibility = 'followers'
    and not is_hidden
    and photo is not null
    and btrim(name) <> ''
    and jsonb_array_length(lines) > 0
    and jsonb_array_length(steps) > 0
    and not public.is_hidden_content(r.user_id, r.id);

create or replace function public.save_public_profile(
  p_display_name text, p_bio text
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  if public.has_blocked_word(p_display_name)
    or public.has_blocked_word(p_bio)
  then
    raise exception 'bad_words';
  end if;

  update public.profiles
  set display_name = nullif(btrim(p_display_name), ''),
      bio = nullif(btrim(p_bio), '')
  where id = (select auth.uid());
end;
$$;

-- The same as before, but a hidden profile is there only for its owner, and
-- recipes the caller reported aren't counted.
create or replace function public.public_profile(p_handle text)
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
    (
      select count(*) from public.shared_recipes r
      where r.user_id = p.id
        and not public.is_reported_by((select auth.uid()), r.user_id, r.id)
    ),
    (select count(*) from public.follows f where f.followee_id = p.id),
    (select count(*) from public.follows f where f.follower_id = p.id)
  from public.profiles p
  where p.handle = lower(p_handle)
    and not public.is_blocked_pair(p.id, (select auth.uid()))
    and (
      p.id = (select auth.uid()) or not public.is_hidden_content(p.id, '')
    );
$$;

create or replace function public.find_people(p_query text)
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
    and not public.is_hidden_content(p.id, '')
  order by p.handle = lower(btrim(p_query)) desc, p.handle
  limit 20;
$$;

-- Hidden people stay in the lists, so they can be unfollowed, but without
-- their own words and photo.
create or replace function public.my_people(p_list text)
returns table (
  id uuid, handle text, display_name text, photo text, is_following boolean
)
language sql
stable
security definer
set search_path = ''
as $$
  select
    p.id, p.handle,
    case when not public.is_hidden_content(p.id, '') then p.display_name end,
    case when not public.is_hidden_content(p.id, '') then p.photo end,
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
      and not public.is_reported_by(f.follower_id, r.user_id, r.id)
  )
  select author_id, handle, display_name, author_photo, shared_at, recipe
  from visible
  where place <= 200 or recipe_id = any (p_keep[1:1000])
  order by place;
$$;

create or replace function public.can_see_recipe_photo(p_path text)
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
      and not public.is_reported_by(f.follower_id, r.user_id, r.id)
  );
$$;

-- Reports a recipe the caller can see, or with p_recipe_id '' the profile.
-- The reporter doesn't see it any more; a reported person is also blocked.
-- After three people nobody sees it until we look.
create function public.report(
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

  if not found or p_author_id = me or not (
    case when p_recipe_id = '' then true else exists (
      select 1
      from public.follows f
      join public.shared_recipes r on r.user_id = f.followee_id
      where f.follower_id = me
        and r.user_id = p_author_id
        and r.id = p_recipe_id
    ) end
  ) then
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

-- What others don't see of the caller, and why. '' is the profile.
create function public.my_hidden_content()
returns table (recipe_id text, reason text)
language sql
stable
security definer
set search_path = ''
as $$
  select recipe_id, reason from public.hidden_content
  where author_id = (select auth.uid());
$$;

-- Only for us, in the dashboard (supabase/README.md): what waits for a look.
create view public.open_reports with (security_invoker = true) as
  select
    r.author_id, p.handle, r.recipe_id,
    coalesce(o.name, p.display_name) as title,
    case
      when r.recipe_id = '' then 'avatars/' || p.id || '/' || p.photo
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
  left join public.hidden_content h
    on h.author_id = r.author_id and h.recipe_id = r.recipe_id
  where r.handled_at is null
  group by r.author_id, p.id, r.recipe_id, o.name, o.photo, h.reason
  order by people desc, first_at;

revoke all on public.open_reports from anon, authenticated;

-- Our answer: it stays and is shown again, or nobody sees it for good.
create function public.close_reports(
  p_author_id uuid, p_recipe_id text, p_stays boolean
)
returns void
language plpgsql
set search_path = ''
as $$
begin
  update public.reports set handled_at = now()
  where author_id = p_author_id
    and recipe_id = p_recipe_id
    and handled_at is null;

  if p_stays then
    delete from public.hidden_content
    where author_id = p_author_id and recipe_id = p_recipe_id;
  else
    insert into public.hidden_content (author_id, recipe_id, reason)
    values (p_author_id, p_recipe_id, 'removed')
    on conflict (author_id, recipe_id) do update set reason = 'removed';
  end if;
end;
$$;

-- Profile photos were open to anyone with the address. Now only signed-in
-- users can open them, and not of somebody blocked or hidden.
create function public.can_see_avatar(p_path text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.profiles p
    where p_path = p.id || '/' || p.photo
      and not public.is_blocked_pair(p.id, (select auth.uid()))
      and not public.is_hidden_content(p.id, '')
  );
$$;

create policy "Users see the avatars of others"
  on storage.objects for select to authenticated
  using (bucket_id = 'avatars' and public.can_see_avatar(name));

update storage.buckets set public = false where id = 'avatars';

revoke all on function
  public.has_blocked_word(text),
  public.is_hidden_content(uuid, text),
  public.is_reported_by(uuid, uuid, text),
  public.check_recipe_words(),
  public.check_handle_words(),
  public.close_reports(uuid, text, boolean),
  public.report(uuid, text, text, text),
  public.my_hidden_content(),
  public.can_see_avatar(text)
from public, anon, authenticated;

-- Only for signed-in users. The security advisor warns about each of these:
-- that is on purpose, because every one checks who is asking.
grant execute on function
  public.report(uuid, text, text, text),
  public.my_hidden_content(),
  public.can_see_avatar(text)
to authenticated;
