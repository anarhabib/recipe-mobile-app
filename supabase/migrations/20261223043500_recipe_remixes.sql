-- Remixes: somebody else's recipe, changed and saved as one's own (Phase 8).
--
-- A remix is a normal row of `own_recipes` that also knows what it was made
-- from. Older versions of the app don't send the two columns and leave them
-- as they are.

alter table public.own_recipes
  -- The id of a recipe as the app has it: one of ours, such as 'shah-plov',
  -- or a user's, 'by:' || author || ':' || id. The app makes both, and the
  -- function below needs exactly this shape.
  add column remix_of text check (
    remix_of ~ '^[a-z0-9-]{1,80}$'
    or remix_of ~ '^by:[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}:[a-z0-9]{1,40}$'
  ),
  -- The author's @name, so the phone can show it without asking. Only the
  -- user reads it here: others get the name from the function below, because
  -- a phone could write anything.
  add column remix_handle text check (char_length(remix_handle) <= 40);

-- What a recipe that is shown to others says about the one it was made from,
-- as keys to add to its JSON. The author isn't named when that recipe never
-- was there, when they are gone or hidden, or when they and the caller have
-- blocked each other. Then the id is only 'by:', so it is still a remix.
create function public.remix_credit(p_author uuid, p_recipe text)
returns jsonb
language sql
stable
set search_path = ''
as $$
  select case
    when r.remix_of is null then '{}'::jsonb
    when r.remix_of not like 'by:%' then
      jsonb_build_object('remix_of', r.remix_of)
    when p.id is null then jsonb_build_object('remix_of', 'by:')
    else jsonb_build_object('remix_of', r.remix_of, 'remix_handle', p.handle)
  end
  from public.own_recipes r
  left join public.own_recipes o
    on o.user_id = case
      when r.remix_of like 'by:%' then split_part(r.remix_of, ':', 2)::uuid
    end
    and o.id = split_part(r.remix_of, ':', 3)
  left join public.profiles p
    on p.id = o.user_id
    and not public.is_blocked_pair(p.id, (select auth.uid()))
    and not public.is_hidden_content(p.id, '')
  where r.user_id = p_author and r.id = p_recipe;
$$;

-- Somebody who deletes their account is no longer named in the recipes of
-- others.
create function public.forget_remix_author()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  update public.own_recipes set remix_handle = null
  where starts_with(remix_of, 'by:' || old.id || ':');

  return null;
end;
$$;

create trigger forget_remix_author
  after delete on public.profiles
  for each row execute function public.forget_remix_author();

revoke all on function
  public.remix_credit(uuid, text), public.forget_remix_author()
from public, anon, authenticated;

-- What friends see of a remix. Only the recipe's JSON in `friend_recipes`
-- grows. The function is changed where it stands, because family recipes
-- change it too and neither may undo the other.
do $migration$
declare
  before constant text :=
    pg_get_functiondef('public.friend_recipes(text[])'::regprocedure);
  after constant text := regexp_replace(
    before,
    '(''visibility'',\s*r\.visibility\s*\))(\s+as recipe)',
    '\1 || public.remix_credit(r.user_id, r.id)\2'
  );
begin
  if position('public.remix_credit' in before) > 0 then
    return;
  end if;

  if after = before then
    raise exception 'friend_recipes has changed: add remix_credit by hand';
  end if;

  execute after;
end;
$migration$;
