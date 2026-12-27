import type { SupabaseClient } from '@supabase/supabase-js';

interface Named {
  id: string;
  name: string;
}

/** What the AI may answer with: only our own ids, never its own numbers. */
export interface Catalog {
  ingredients: Named[];
  recipes: Named[];

  /** The ingredients our recipes use, which are the ones in My pantry. */
  pantryIds: Set<string>;
}

/** The catalog without what this user must not get. */
export function without(catalog: Catalog, avoidIds: string[]): Catalog {
  const avoid = new Set(avoidIds);

  return {
    recipes: catalog.recipes,
    ingredients: catalog.ingredients.filter(({ id }) => !avoid.has(id)),
    pantryIds: new Set([...catalog.pantryIds].filter((id) => !avoid.has(id))),
  };
}

const pageSize = 1000;
const keepFor = 10 * 60 * 1000;

let saved: { catalog: Catalog; at: number } | null = null;

/** The catalog, kept in memory between calls for ten minutes. */
export async function loadCatalog(admin: SupabaseClient): Promise<Catalog> {
  if (saved !== null && Date.now() - saved.at < keepFor) return saved.catalog;

  const [ingredients, recipes, used] = await Promise.all([
    readAll(admin, 'ingredients', 'id, name', ['id']),
    readAll(admin, 'recipes', 'id, title', ['id']),
    readAll(admin, 'recipe_ingredients', 'recipe_id, ingredient_id', [
      'recipe_id',
      'ingredient_id',
    ]),
  ]);

  const catalog = {
    ingredients: ingredients.map((row) => named(row.id, row.name)),
    recipes: recipes.map((row) => named(row.id, row.title)),
    pantryIds: new Set(used.map((row) => String(row.ingredient_id))),
  };
  saved = { catalog, at: Date.now() };

  return catalog;
}

/** Both names help: the AI knows our dishes better in Azerbaijani. */
function named(id: unknown, text: unknown): Named {
  const { az, en } = text as { az: string; en?: string };

  return { id: String(id), name: en ? `${en} / ${az}` : az };
}

async function readAll(
  admin: SupabaseClient,
  table: string,
  columns: string,
  order: string[],
): Promise<Record<string, unknown>[]> {
  const rows: Record<string, unknown>[] = [];

  while (true) {
    let query = admin.from(table).select(columns);
    for (const column of order) query = query.order(column);
    const { data, error } = await query
      .range(rows.length, rows.length + pageSize - 1);
    if (error) throw error;

    rows.push(...(data as unknown as Record<string, unknown>[]));
    if (data.length < pageSize) return rows;
  }
}
