-- Names of ingredients that users didn't find in our list ("Siyahıda
-- yoxdur?" in the ingredient search). Anyone may send one, also without an
-- account. Nobody can read them from the app: only we do, in the Supabase
-- dashboard. No user id is kept.

create table public.ingredient_requests (
  id bigint generated always as identity primary key,
  name text not null check (
    char_length(btrim(name)) between 1 and 80
    and char_length(name) <= 80
  ),
  language_code text not null check (language_code in ('az', 'ru', 'en')),
  created_at timestamptz not null default now()
);

create index ingredient_requests_created_at_idx
  on public.ingredient_requests (created_at);

alter table public.ingredient_requests enable row level security;

create policy "Everyone asks for ingredients"
  on public.ingredient_requests for insert to anon, authenticated
  with check (true);

-- A second lock: the app can only add these two columns, never read, change
-- or delete a row.
revoke all on public.ingredient_requests from anon, authenticated;
grant insert (name, language_code)
  on public.ingredient_requests to anon, authenticated;

-- The app's key is public, so a script could fill the free database. Five
-- hundred a day is far more than we expect.
create function public.cap_ingredient_requests()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if (
    select count(*) from public.ingredient_requests
    where created_at > now() - interval '1 day'
  ) >= 500 then
    raise exception 'Too many ingredient requests today';
  end if;

  return new;
end;
$$;

revoke execute on function public.cap_ingredient_requests()
  from public, anon, authenticated;

create trigger cap_ingredient_requests
  before insert on public.ingredient_requests
  for each row execute function public.cap_ingredient_requests();
