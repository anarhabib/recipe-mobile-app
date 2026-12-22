-- Fast food made at home and sweets are categories of their own.
-- An app built before them can't read a recipe with these codes, so load the
-- new seed only after the new app version is on the phones.

alter table public.recipes drop constraint recipes_categories_check;
alter table public.recipes add constraint recipes_categories_check
  check (categories <@ array[
    'bowl', 'breakfast', 'fast-food', 'hearty', 'soup', 'sweets'
  ]);
