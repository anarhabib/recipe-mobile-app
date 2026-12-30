-- Who a recipe or its photo comes from, shown at the end of the recipe page.
alter table public.recipes
  add column credit_name text,
  add column credit_url text check (credit_url like 'https://%'),
  add column credit_covers text
    check (credit_covers in ('recipe_and_photo', 'recipe', 'photo')),
  add constraint recipes_credit_complete
    check (num_nulls(credit_name, credit_url, credit_covers) in (0, 3));
