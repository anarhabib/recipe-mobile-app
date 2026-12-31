// What a waiting recipe lacks, and the filters by it.
import { button, el } from './dom.js';

// Short words for `queue_recipe_problem` and `queue_photo_problem`.
const lacks = {
  title: 'Ad natamam',
  kitchen: 'Mətbəx tanınmır',
  details: 'Vaxt, porsiya və ya çətinlik yoxdur',
  ingredients: 'Ərzaq siyahısında səhv',
  new_ingredients: 'Yeni ərzaq natamam',
  steps: 'Addımlar natamam',
  source: 'Resept mənbəyi yoxdur',
  author: 'Şəkil müəllifi yoxdur',
  license: 'Şəkil lisenziyası yoxdur',
  link: 'Şəkil linki yoxdur',
};

const filters = {
  all: ['Hamısı', () => true],
  noPhoto: ['Şəkilsiz', (item) => !item.photo],
  noRecipe: ['Reseptsiz', (item) => item.has_recipe === false],
  incomplete: ['Nəsə çatışmır', (item) => missingOf(item).length > 0],
  doubts: ['Şübhəli', (item) => item.doubts > 0],
};

let chosen = 'all';

/** Everything that the item lacks, in words; empty when it is complete. */
export function missingOf(item) {
  const photo = item.photo ? lacks[item.photo_problem] : 'Şəkil yoxdur';
  const recipe =
    item.has_recipe === false ? 'Resept yoxdur' : lacks[item.recipe_problem];

  return [recipe, photo].filter(Boolean);
}

export function filtered(items) {
  const [, matches] = filters[chosen];

  return items.filter(matches);
}

/** One button for each filter, with how many recipes of the list it keeps. */
export function filterBar(items, reload) {
  const buttons = Object.entries(filters).map(([name, [label, matches]]) => {
    const choose = () => {
      chosen = name;
      reload();
    };
    const count = items.filter(matches).length;

    return button(`${label} (${count})`, choose, name === chosen);
  });

  return el('div', { className: 'actions start' }, ...buttons);
}
