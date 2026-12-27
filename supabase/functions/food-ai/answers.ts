import type { Catalog } from './catalog.ts';
import type { Kind } from './kinds.ts';
import { Problem } from './problem.ts';

interface Line {
  ingredient_id: string;
  grams: number;
}

const maxNameLength = 60;
const maxStepLength = 400;
const maxSteps = 6;
const maxLines = 15;
const maxGrams = 2000;

/**
 * The AI's answer with everything we don't know taken out. Only names, ids
 * and grams pass: whatever it says about calories never reaches the app.
 */
export function checkedAnswer(
  kind: Kind,
  answer: unknown,
  catalog: Catalog,
): Record<string, unknown> {
  if (typeof answer !== 'object' || answer === null) {
    throw new Problem('busy');
  }
  const fields = answer as Record<string, unknown>;

  switch (kind) {
    case 'plate_photo':
      return plate(fields, catalog);
    case 'fridge_photo':
      return fridge(fields, catalog);
    case 'pantry_idea':
      return idea(fields, catalog);
  }
}

function plate(fields: Record<string, unknown>, catalog: Catalog) {
  const lines = linesOf(fields.lines, idsOf(catalog));
  const recipe = catalog.recipes.find(({ id }) => id === fields.recipe_id);
  if (fields.is_food !== true || (lines.length === 0 && !recipe)) {
    throw new Problem('not_found');
  }

  return {
    recipe_id: recipe?.id ?? null,
    portion: halves(fields.portion),
    name: textOf(fields.name, maxNameLength),
    lines,
  };
}

function fridge(fields: Record<string, unknown>, catalog: Catalog) {
  const ids = pantryIdsOf(fields.ingredient_ids, catalog);
  const unsure = pantryIdsOf(fields.unsure_ids, catalog)
    .filter((id) => !ids.includes(id));
  if (ids.length === 0 && unsure.length === 0) throw new Problem('not_found');

  return { ingredient_ids: ids, unsure_ids: unsure };
}

/** The ids of [found] that My pantry has, each once. */
function pantryIdsOf(found: unknown, catalog: Catalog): string[] {
  const list = Array.isArray(found) ? found : [];

  return [...new Set(list)].filter((id): id is string =>
    typeof id === 'string' && catalog.pantryIds.has(id)
  );
}

function idea(fields: Record<string, unknown>, catalog: Catalog) {
  // A line we would drop may still be named in the steps, so no part of
  // such an idea can be trusted.
  if (hasOtherFood(fields.lines, catalog.pantryIds)) throw new Problem('busy');

  const name = textOf(fields.name, maxNameLength);
  const lines = linesOf(fields.lines, catalog.pantryIds);
  const steps = (Array.isArray(fields.steps) ? fields.steps : [])
    .map((step) => textOf(step, maxStepLength))
    .filter((step) => step !== '')
    .slice(0, maxSteps);
  // Half an idea is no idea. Asking again may help, so it isn't not_found.
  if (name === '' || lines.length < 2 || steps.length === 0) {
    throw new Problem('busy');
  }

  return {
    name,
    servings: clamp(Math.round(numberOf(fields.servings, 1)), 1, 4),
    lines,
    steps,
  };
}

function idsOf(catalog: Catalog): Set<string> {
  return new Set(catalog.ingredients.map(({ id }) => id));
}

function hasOtherFood(value: unknown, known: Set<string>): boolean {
  const list = Array.isArray(value) ? value : [];

  return list.some((item) => !known.has(item?.ingredient_id));
}

/** Known ingredients, each once, with grams that can be true. */
function linesOf(value: unknown, known: Set<string>): Line[] {
  const grams = new Map<string, number>();

  for (const item of Array.isArray(value) ? value : []) {
    const id = item?.ingredient_id;
    const weight = numberOf(item?.grams, 0);
    if (typeof id !== 'string' || !known.has(id) || weight <= 0) continue;

    grams.set(id, clamp((grams.get(id) ?? 0) + weight, 1, maxGrams));
  }

  return [...grams]
    .slice(0, maxLines)
    .map(([ingredient_id, weight]) => ({
      ingredient_id,
      grams: Math.round(weight),
    }));
}

function halves(value: unknown): number {
  return clamp(Math.round(numberOf(value, 1) * 2) / 2, 0.5, 3);
}

function numberOf(value: unknown, otherwise: number): number {
  return typeof value === 'number' && Number.isFinite(value)
    ? value
    : otherwise;
}

function textOf(value: unknown, maxLength: number): string {
  if (typeof value !== 'string') return '';

  return value.replace(/\s+/g, ' ').trim().slice(0, maxLength).trim();
}

function clamp(value: number, least: number, most: number): number {
  return Math.min(Math.max(value, least), most);
}
