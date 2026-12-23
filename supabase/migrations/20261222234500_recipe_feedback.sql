-- What users think of a recipe ("Rəy bildir" on Recipe detail).
-- Anyone may send it, also without an account. Nobody can read it from the
-- app: only we do, in the Supabase dashboard. No user id is kept.
--
-- recipe_id has no foreign key on purpose: taking a recipe out must not
-- delete what was said about it.

create table public.recipe_feedback (
  id bigint generated always as identity primary key,
  recipe_id text not null check (char_length(recipe_id) between 1 and 100),
  kind text not null check (kind in (
    'liked', 'wrong_amount', 'unclear_step', 'text_mistake', 'wrong_photo',
    'other'
  )),
  note text check (char_length(note) <= 500),
  language_code text not null check (language_code in ('az', 'ru', 'en')),
  created_at timestamptz not null default now()
);

create index recipe_feedback_created_at_idx
  on public.recipe_feedback (created_at);

alter table public.recipe_feedback enable row level security;

create policy "Everyone sends feedback"
  on public.recipe_feedback for insert to anon, authenticated
  with check (true);

-- A second lock: the app can only add these four columns, never read, change
-- or delete a row.
revoke all on public.recipe_feedback from anon, authenticated;
grant insert (recipe_id, kind, note, language_code)
  on public.recipe_feedback to anon, authenticated;

-- The app's key is public, so a script could fill the free database. A
-- thousand a day is far more than we expect.
create function public.cap_recipe_feedback()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if (
    select count(*) from public.recipe_feedback
    where created_at > now() - interval '1 day'
  ) >= 1000 then
    raise exception 'Too much feedback today';
  end if;

  return new;
end;
$$;

revoke execute on function public.cap_recipe_feedback()
  from public, anon, authenticated;

create trigger cap_recipe_feedback
  before insert on public.recipe_feedback
  for each row execute function public.cap_recipe_feedback();
