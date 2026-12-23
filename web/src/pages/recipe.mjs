import { amountText } from '../amounts.mjs';
import { escapeHtml, said } from '../html.mjs';
import { inEach } from '../languages.mjs';
import { openButton, page } from '../layout.mjs';
import { texts } from '../texts.mjs';

export function recipePage(site, recipe) {
  const kcal = Math.round(recipe.nutrition.calories);

  return page({
    site,
    path: `/r/${recipe.id}`,
    title: `${recipe.title.az} · Nush`,
    description: `${recipe.kitchen.name.az} · ${recipe.time_minutes} ${texts.minutes.az} · ${kcal} ${texts.kcal.az} ${texts.perServing.az}`,
    image: `/photos/${recipe.image}`,
    scripts: ['open_app.js'],
    body: `<article class="recipe">
<img class="photo rise" src="/photos/${escapeHtml(recipe.image)}" alt="">
<div class="rise">
<p class="facts">${said(recipe.kitchen.name)} · ${recipe.time_minutes} ${said(texts.minutes)} · ${said(texts[recipe.difficulty])}</p>
<h1>${said(recipe.title)}</h1>
</div>
${numbers(recipe.nutrition)}
<section class="glass panel rise">
<h2>${said(texts.ingredients)}<span class="aside">${said(servings(recipe.servings))}</span></h2>
<ul class="lines">${recipe.lines.map(line).join('')}</ul>
</section>
<section class="glass panel rise">
<h2>${said(texts.steps)}</h2>
<ol class="steps">${recipe.steps.map(step).join('')}</ol>
</section>
${credit(recipe.credit)}
</article>
${openButton(site, `nush://r/${recipe.id}`)}`,
  });
}

function servings(count) {
  return {
    az: `${count} porsiya`,
    ru: `порций: ${count}`,
    en: count === 1 ? '1 serving' : `${count} servings`,
  };
}

function numbers(nutrition) {
  const macro = (name) =>
    `<div><dt>${said(texts[name])}</dt><dd>${Math.round(nutrition[name])} ${said(texts.grams)}</dd></div>`;

  return `<dl class="numbers glass rise">
<div class="kcal"><dt>${said(texts.perServing)}</dt><dd>${Math.round(nutrition.calories)} ${said(texts.kcal)}</dd></div>
${macro('protein')}${macro('carbs')}${macro('fat')}
</dl>`;
}

function line({ food, amount }) {
  const amounts = inEach((code) => amountText(amount, food.unit, code));

  return `<li><span>${said(food.name)}</span><b>${said(amounts)}</b></li>`;
}

function step({ title, text }) {
  return `<li><h3>${said(title)}</h3><p>${said(text)}</p></li>`;
}

/** The photo's license asks for the author, the license and both links. */
function credit({ original, author, license }) {
  const link = ({ href, text }) =>
    `<a href="${escapeHtml(href)}" rel="noopener">${escapeHtml(text)}</a>`;

  return `<p class="credit">${said(texts.photo)}: ${link(original)}, ${escapeHtml(author)}, ${link(license)}, ${said(texts.photoCut)}.</p>`;
}
