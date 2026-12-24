import { said } from '../html.mjs';
import { page, twoLineTitle } from '../layout.mjs';
import { storeButtons } from '../stores.mjs';
import { texts } from '../texts.mjs';

import { dishes, features, numbers } from './home-recipes.mjs';
import { about, ending, faq, plus } from './home-more.mjs';

export function homePage(site, recipes) {
  return page({
    site,
    path: '/',
    title: `Nush: ${texts.tagline.az}`,
    description: texts.heroText.az,
    image: '/hero.webp',
    body: `${hero(site)}
${features()}
${dishes(recipes)}
${numbers(recipes)}
${plus()}
${faq()}
${about(site)}
${ending(site)}`,
  });
}

function hero(site) {
  return `<section class="intro rise">
<div>
${twoLineTitle(texts.heroLight, texts.heroBold)}
<p class="lead">${said(texts.heroText)}</p>
${storeButtons(site)}
</div>
<img src="/hero.webp" width="994" height="1360" alt="${texts.heroAlt.az}">
</section>`;
}
