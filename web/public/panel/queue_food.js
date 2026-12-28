// The words and numbers of a waiting recipe.
import { rows } from './api.js';

export const languages = ['az', 'ru', 'en'];

export const allergenNames = {
  gluten: 'qlüten',
  milk: 'süd',
  eggs: 'yumurta',
  fish: 'balıq',
  crustaceans: 'xərçəngkimilər',
  molluscs: 'molyusklar',
  peanuts: 'yer fındığı',
  tree_nuts: 'ağac qoz-fındığı',
  soy: 'soya',
  sesame: 'küncüt',
  celery: 'kərəviz',
  mustard: 'xardal',
  sulphites: 'sulfit',
  lupin: 'lüpin',
};

export const units = {
  g: 'q',
  piece: 'ədəd',
  sheet: 'vərəq',
  tbsp: 'x.q.',
  clove: 'diş',
};

export const difficulties = { easy: 'asan', medium: 'orta', hard: 'çətin' };

export const diets = {
  halal: 'halal',
  vegetarian: 'vegetarian',
  gluten_free: 'qlütensiz',
};

export const problems = {
  title: 'Ad üç dildə olmalıdır.',
  kitchen: 'Mətbəx tanınmır.',
  details: 'Vaxt, porsiya və çətinlik doldurulmalıdır.',
  ingredients: 'Ərzaq siyahısında səhv var (miqdar, təkrar və ya tanınmayan).',
  new_ingredients: 'Yeni ərzağın adı və ya allergen siyahısı tam deyil.',
  steps: 'Addımlar üç dildə tam olmalıdır.',
  source: 'Resept mənbəyinin adı və linki (https) lazımdır.',
  photo: 'Şəkil yoxdur.',
  author: 'Şəklin müəllifi yazılmayıb.',
  license: 'Şəklin lisenziyası yazılmayıb.',
  link: 'Şəklin orijinal linki yoxdur.',
};

const columns = [
  'id,name,unit,grams_per_unit,calories_per_100g,protein,carbs,fat',
  'saturates,sugars,salt,allergens,may_contain',
].join(',');

let catalog;

/** Kitchen names by id: the catalog's, and this recipe's new one. */
export async function kitchensOf(payload) {
  const all = await rows('kitchens', 'id,name');
  const names = Object.fromEntries(all.map(({ id, name }) => [id, name.az]));
  const fresh = payload.new_kitchen;
  if (fresh && !names[fresh.id]) names[fresh.id] = `${fresh.name?.az} (yeni)`;

  return names;
}

/** The catalog's ingredients and the new ones of this recipe, by id. */
export async function foodOf(payload) {
  catalog ??= await rows('ingredients', columns);
  const all = [...catalog, ...(payload.new_ingredients ?? [])];

  return new Map(all.map((item) => [item.id, item]));
}

/** One serving, added up as in the app; null when a number is missing. */
export function perServing(recipe, food, key) {
  let total = 0;
  for (const line of recipe.ingredients) {
    const item = food.get(line.ingredient_id);
    if (typeof item?.[key] !== 'number') return null;

    total += (item[key] * line.amount * item.grams_per_unit) / 100;
  }

  return total / recipe.servings;
}

export function names(codes) {
  return codes.map((code) => allergenNames[code] ?? code).join(', ');
}

/** Uncertain or unknown allergens, one sentence each. */
export function doubts(recipe, food) {
  return recipe.ingredients.flatMap((line) => {
    const item = food.get(line.ingredient_id);
    const name = item?.name?.az ?? line.ingredient_id;
    if (!Array.isArray(item?.allergens)) {
      return [[name, 'allergenləri yoxlanmayıb.']];
    }
    if (!item.may_contain?.length) return [];

    return [[name, `tərkibində ${names(item.may_contain)} ola bilər.`]];
  });
}
