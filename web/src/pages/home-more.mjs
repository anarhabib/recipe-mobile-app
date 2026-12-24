import { said } from '../html.mjs';
import { contactLine, questions, textList, twoLine } from '../parts.mjs';
import { storeButtons } from '../stores.mjs';
import { texts } from '../texts.mjs';

const free = [texts.freeRecipes, texts.freeBasket, texts.freeDiary, texts.freeOwn];
const extra = [texts.plusMenu, texts.plusPlate, texts.plusFridge, texts.plusIdeas];

const plans = ['monthly', 'yearly', 'founder'];

const answered = ['free', 'account', 'phones', 'languages', 'calories'];

export function plus() {
  const mark = '<span class="plus-mark">Plus<i aria-hidden="true"></i></span>';

  return `<section id="plus" class="block">
${twoLine('h2', texts.plusLight, texts.plusBold)}
<div class="columns">
<div class="glass"><h3>${said(texts.free)}</h3>${textList(free)}</div>
<div class="glass"><h3>Nush ${mark}</h3>${textList(extra)}</div>
</div>
<div class="plans">${plans.map(plan).join('')}</div>
<p class="small">${said(texts.plusNote)}</p>
</section>`;
}

function plan(name) {
  return `<div class="glass"><p><strong>${said(texts[name])}</strong><b>${said(texts.soon)}</b></p><p>${said(texts[`${name}Note`])}</p></div>`;
}

export function faq() {
  const items = answered.map((name) => [texts[`${name}Question`], texts[`${name}Answer`]]);

  return `<section id="suallar" class="block">
${twoLine('h2', texts.questionsLight, texts.questionsBold)}
${questions(items)}
</section>`;
}

export function about(site) {
  return `<section id="haqqimizda" class="block columns">
<article class="glass"><h3>${said(texts.aboutTitle)}</h3><p>${said(texts.aboutText)}</p></article>
<article class="glass"><h3>${said(texts.contact)}</h3>${contactLine(site)}</article>
</section>`;
}

export function ending(site) {
  return `<section class="block ending">
${twoLine('h2', texts.endLight, texts.endBold)}
${storeButtons(site)}
</section>`;
}
