import { escapeHtml, said } from '../html.mjs';
import { twoLine } from '../parts.mjs';
import { texts } from '../texts.mjs';

/** Dishes on the first page: ours first, then a few from elsewhere. */
const shownIds = [
  'shah-plov',
  'lamb-dolma',
  'qutab-greens',
  'menemen',
  'salmon-poke-bowl',
  'pesto-gnocchi',
];

const featureNames = ['recipes', 'cook', 'diary', 'basket', 'pantry', 'friends'];

export function features() {
  const cards = featureNames.map(
    (name) => `<article class="glass"><h3>${said(texts[`${name}Title`])}</h3><p>${said(texts[`${name}Text`])}</p></article>`,
  );

  return `<section id="imkanlar" class="block">
${twoLine('h2', texts.featuresLight, texts.featuresBold)}
<div class="cards">${cards.join('')}</div>
</section>`;
}

export function dishes(recipes) {
  const cards = shownIds.map((id) => dishCard(find(recipes, id)));

  return `<section class="block">
${twoLine('h2', texts.ideasLight, texts.ideasBold)}
<div class="grid">${cards.join('')}</div>
</section>`;
}

export function numbers(recipes) {
  const kebab = find(recipes, 'lula-kebab');

  return `<section class="block">
<div class="source glass">
<div>${twoLine('h2', texts.numbersLight, texts.numbersBold)}<p>${said(texts.numbersText)}</p></div>
<img src="/photos/${escapeHtml(kebab.image)}" alt="${escapeHtml(kebab.title.az)}" loading="lazy">
</div>
</section>`;
}

function find(recipes, id) {
  const recipe = recipes.find((it) => it.id === id);
  if (!recipe) throw new Error(`The first page shows ${id}, which is gone`);

  return recipe;
}

function dishCard(recipe) {
  const kcal = Math.round(recipe.nutrition.calories);

  return `<a class="dish" href="/r/${recipe.id}">
<img src="/photos/${escapeHtml(recipe.image)}" alt="" loading="lazy">
<strong>${said(recipe.title)}</strong>
<span class="pill">${kcal} ${said(texts.kcal)} · ${recipe.time_minutes} ${said(texts.minutes)}</span>
</a>`;
}
