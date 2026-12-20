-- Some local foods, such as təndir çörəyi, are in no food table we may use.
-- They have the values of the most similar food, and the app must show ≈
-- before every number made from them. See assets/seed/SOURCES.md.

alter table public.ingredients
  add column is_approximate boolean not null default false;
