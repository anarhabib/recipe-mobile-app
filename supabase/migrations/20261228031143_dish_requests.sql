-- Dishes that users want ("Bu yeməyi istəyirəm"). We check the source and
-- the allergens before a recipe is added. The same rules as for
-- ingredient_requests: anyone may send one, nobody can read them from the
-- app, no user id is kept. The admin panel reads them through its own
-- functions and marks them with `handled_at`.

create table public.dish_requests (
  id bigint generated always as identity primary key,
  name text not null check (
    char_length(btrim(name)) between 1 and 80
    and char_length(name) <= 80
  ),
  language_code text not null check (language_code in ('az', 'ru', 'en')),
  created_at timestamptz not null default now(),
  handled_at timestamptz
);

create index dish_requests_created_at_idx
  on public.dish_requests (created_at);

alter table public.dish_requests enable row level security;

create policy "Everyone asks for dishes"
  on public.dish_requests for insert to anon, authenticated
  with check (true);

revoke all on public.dish_requests from anon, authenticated;
grant insert (name, language_code)
  on public.dish_requests to anon, authenticated;

create function public.cap_dish_requests()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if (
    select count(*) from public.dish_requests
    where created_at > now() - interval '1 day'
  ) >= 500 then
    raise exception 'Too many dish requests today';
  end if;

  return new;
end;
$$;

revoke execute on function public.cap_dish_requests()
  from public, anon, authenticated;

create trigger cap_dish_requests
  before insert on public.dish_requests
  for each row execute function public.cap_dish_requests();
