import type { Catalog } from './catalog.ts';
import type { Kind } from './kinds.ts';
import { Problem } from './problem.ts';

interface Line {
  ingredient_id: string;
  grams: number;
}

const maxNameLength = 60;
const maxLines = 15;
const maxMissing = 10;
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
  }
}

function plate(fields: Record<string, unknown>, catalog: Catalog) {
  const known = idsOf(catalog);
  const lines = linesOf(fields.lines, known);
  const missing = missingOf(fields, known);
  const recipe = catalog.recipes.find(({ id }) => id === fields.recipe_id);
  const isEmpty = lines.length === 0 && missing.length === 0 && !recipe;
  if (fields.is_food !== true || isEmpty) throw new Problem('not_found');

  return {
    recipe_id: recipe?.id ?? null,
    portion: halves(fields.portion),
    name: textOf(fields.name, maxNameLength),
    lines,
    missing,
  };
}

/**
 * The names of the foods we don't have: those the AI says are missing, and
 * any id it made up, so that nothing on the plate is dropped unnoticed.
 */
function missingOf(
  fields: Record<string, unknown>,
  known: Set<string>,
): string[] {
  const named = Array.isArray(fields.missing) ? fields.missing : [];
  const made = (Array.isArray(fields.lines) ? fields.lines : [])
    .map((line) => line?.ingredient_id)
    .filter((id) => typeof id === 'string' && !known.has(id))
    .map((id: string) => id.replaceAll('-', ' '));
  const names = [...named, ...made]
    .map((name) => textOf(name, maxNameLength))
    .filter((name) => name !== '');

  return [...new Set(names)].slice(0, maxMissing);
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

function idsOf(catalog: Catalog): Set<string> {
  return new Set(catalog.ingredients.map(({ id }) => id));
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
