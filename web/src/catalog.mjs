import { readFileSync } from 'node:fs';

import { readCredits } from './credits.mjs';
import { perServing } from './nutrition.mjs';

const assets = new URL('../../assets/', import.meta.url);

export const photoFolder = new URL('images/recipes/', assets);

/**
 * Nush's own recipes, from the same files the app's server is filled with.
 * Recipes that users write are not here, and the site can't reach them.
 */
export function readCatalog() {
  const seed = JSON.parse(readFileSync(new URL('seed/recipes.json', assets)));
  const credits = readCredits(
    readFileSync(new URL('CREDITS.md', photoFolder), 'utf8'),
  );
  const kitchens = new Map(seed.kitchens.map((it) => [it.id, it]));
  const ingredients = new Map(seed.ingredients.map((it) => [it.id, it]));

  return seed.recipes.map((recipe) => {
    const credit = credits.get(recipe.image);
    if (!credit) throw new Error(`${recipe.id}: its photo has no credit`);

    return {
      ...recipe,
      credit,
      kitchen: kitchens.get(recipe.kitchen_id),
      nutrition: perServing(recipe, ingredients),
      lines: recipe.ingredients.map((line) => ({
        amount: line.amount,
        food: ingredients.get(line.ingredient_id),
      })),
    };
  });
}
