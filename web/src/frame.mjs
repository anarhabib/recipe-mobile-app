import { escapeHtml, said } from './html.mjs';
import { languageNames, languages } from './languages.mjs';
import { texts } from './texts.mjs';

const fullNames = { az: 'Azərbaycanca', ru: 'Русский', en: 'English' };

const menu = [
  ['imkanlar', texts.navFeatures],
  ['plus', texts.navPlus],
  ['suallar', texts.navQuestions],
  ['haqqimizda', texts.navAbout],
];

export function header() {
  const links = menu.map(([id, label]) => `<a href="/#${id}">${said(label)}</a>`);

  return `<header class="top">
<a class="logo" href="/" aria-label="Nush">nush<span>.</span></a>
<nav class="menu">${links.join('')}</nav>
<div class="languages glass" role="group" aria-label="${texts.language.az}">${picks(languageNames)}</div>
<details class="languages-small">
<summary class="glass" aria-label="${texts.language.az}">${said(languageNames)}<svg aria-hidden="true" viewBox="0 0 10 6"><path d="M1 1l4 4 4-4"></path></svg></summary>
<div>${picks(fullNames)}</div>
</details>
</header>`;
}

function picks(names) {
  return languages
    .map((code) => `<button type="button" data-pick="${code}" lang="${code}">${names[code]}</button>`)
    .join('');
}

export function footer(site) {
  const email = `mailto:${escapeHtml(site.contactEmail ?? '')}`;
  const links = [
    ['/support', texts.support],
    ['/delete-account', texts.deleteAccount],
    ['/privacy', texts.privacy],
    ['/terms', texts.terms],
    ['/credits', texts.photoAuthors],
    [email, texts.contact],
  ];

  return `<footer>${links.map(([href, label]) => `<a href="${href}">${said(label)}</a>`).join('')}</footer>`;
}

