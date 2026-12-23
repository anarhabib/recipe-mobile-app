-- What is running low, where it is kept, and an unknown date for what was at
-- home before dates were kept. Old apps don't send the new columns.
alter table public.pantry_items
  add column is_low boolean not null default false,
  add column place text check (place in ('fridge', 'freezer', 'shelf')),
  alter column added_at drop not null;
