-- The allergens of each ingredient, from the 14 that EU food labels name.
-- `allergens` it always has, `may_contain` only some brands of it have. A
-- null `allergens` means that nobody has looked, so the app never calls it
-- safe.

alter table public.ingredients
  add column allergens text[],
  add column may_contain text[] not null default '{}';
