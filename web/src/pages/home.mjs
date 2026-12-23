import { escapeHtml, said } from '../html.mjs';
import { page, storeButton, twoLineTitle } from '../layout.mjs';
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

export function homePage(site, recipes) {
  const shown = shownIds.map((id) => {
    const recipe = recipes.find((it) => it.id === id);
    if (!recipe) throw new Error(`The first page shows ${id}, which is gone`);

    return recipe;
  });

  return page({
    site,
    path: '/',
    title: `Nush: ${texts.tagline.az}`,
    description: texts.heroText.az,
    image: `/photos/${shown[0].image}`,
    body: `<section class="hero rise">
${twoLineTitle(texts.heroLight, texts.heroBold)}
<p class="lead">${said(texts.heroText)}</p>
${storeButton(site)}
</section>
<section class="dishes rise">
<h2>${said(texts.someRecipes)}</h2>
<div class="grid">${shown.map(dishCard).join('')}</div>
</section>
<section class="features rise">
${feature(texts.cookTitle, texts.cookText)}
${feature(texts.countTitle, texts.countText)}
${feature(texts.shopTitle, texts.shopText)}
</section>`,
  });
}

function dishCard(recipe) {
  return `<a class="dish" href="/r/${recipe.id}">
<img src="/photos/${escapeHtml(recipe.image)}" alt="" loading="lazy">
<strong>${said(recipe.title)}</strong>
<span class="pill">${Math.round(recipe.nutrition.calories)} ${said(texts.kcal)}</span>
</a>`;
}

function feature(title, text) {
  return `<article class="glass"><h3>${said(title)}</h3><p>${said(text)}</p></article>`;
}
