-- A number that grows when a recipe's photo is uploaded again under the same
-- name. The app puts it into the photo's address, so a new photo is loaded
-- at once, and an unchanged one is never asked for again.

alter table public.recipes
  add column photo_version integer not null default 1;

-- Runs with its owner's rights: an upload is done by the storage role, which
-- may not change the recipes.
create function public.bump_photo_version()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  -- Names look like card/shah-plov.jpg and full/shah-plov.jpg. This also
  -- raises the catalog version, through the trigger on recipes.
  update public.recipes
  set photo_version = photo_version + 1
  where image = split_part(new.name, '/', 2);

  return null;
end;
$$;

revoke execute on function public.bump_photo_version()
  from public, anon, authenticated;

create trigger catalog_photo_uploaded
  after insert on storage.objects
  for each row
  when (new.bucket_id = 'catalog-photos')
  execute function public.bump_photo_version();

create trigger catalog_photo_replaced
  after update on storage.objects
  for each row
  when (
    new.bucket_id = 'catalog-photos'
    and (
      new.name is distinct from old.name
      or new.metadata ->> 'eTag' is distinct from old.metadata ->> 'eTag'
    )
  )
  execute function public.bump_photo_version();
