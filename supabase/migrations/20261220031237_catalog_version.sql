-- One number that grows with every change of the recipe catalog. The app asks
-- for it at each start and downloads the recipes only when it has changed.
-- A date per row would miss deleted rows.

create table public.catalog_version (
  is_only boolean primary key default true check (is_only),
  version bigint not null default 1
);

insert into public.catalog_version default values;

create function public.bump_catalog_version()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  update public.catalog_version set version = version + 1 where is_only;

  return null;
end;
$$;

-- Once per statement, so importing thousands of rows stays quick.
create trigger bump_catalog_version
  after insert or update or delete or truncate on public.kitchens
  for each statement execute function public.bump_catalog_version();
create trigger bump_catalog_version
  after insert or update or delete or truncate on public.ingredients
  for each statement execute function public.bump_catalog_version();
create trigger bump_catalog_version
  after insert or update or delete or truncate on public.recipes
  for each statement execute function public.bump_catalog_version();
create trigger bump_catalog_version
  after insert or update or delete or truncate on public.recipe_ingredients
  for each statement execute function public.bump_catalog_version();
create trigger bump_catalog_version
  after insert or update or delete or truncate on public.recipe_steps
  for each statement execute function public.bump_catalog_version();

-- Everyone may read it, and nobody can change it from the app.
alter table public.catalog_version enable row level security;

create policy "Everyone reads the catalog version"
  on public.catalog_version for select to anon, authenticated using (true);

revoke all on public.catalog_version from anon, authenticated;
grant select on public.catalog_version to anon, authenticated;
revoke execute on function public.bump_catalog_version()
  from public, anon, authenticated;
