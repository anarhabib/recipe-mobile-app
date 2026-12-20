-- What decides whether a dish is healthy, see docs/HEALTHY_FOOD.md: saturated
-- fat, all sugars and salt in grams per 100 g, and what kind of food it is.
-- Null means that nobody has looked it up yet.

alter table public.ingredients
  add column saturates numeric check (saturates >= 0),
  add column sugars numeric check (sugars >= 0),
  add column salt numeric check (salt >= 0),
  add column food_group text check (
    food_group in (
      'vegetable', 'fruit', 'dried-fruit', 'whole-grain', 'dairy', 'cheese',
      'lean-meat', 'egg', 'pulse', 'dry-pulse', 'seafood', 'nuts', 'soy',
      'added-sugar', 'processed-meat', 'other'
    )
  );
