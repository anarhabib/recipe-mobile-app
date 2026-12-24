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
<div class="controls">
${themeSwitch()}
<div class="languages glass" role="group" aria-label="${texts.language.az}">${picks(languageNames)}</div>
<details class="languages-small">
<summary class="glass" aria-label="${texts.language.az}">${said(languageNames)}<svg aria-hidden="true" viewBox="0 0 10 6"><path d="M1 1l4 4 4-4"></path></svg></summary>
<div>${picks(fullNames)}</div>
</details>
</div>
</header>`;
}

/** A moon in light mode, a sun in dark mode. `theme.js` makes it work. */
function themeSwitch() {
  return `<button type="button" class="theme glass" data-theme-switch aria-pressed="false">
<span class="hidden-text">${said(texts.darkMode)}</span>
<svg class="moon" aria-hidden="true" viewBox="0 0 24 24"><path d="M20 14.5A8.5 8.5 0 0 1 9.5 4a8.5 8.5 0 1 0 10.5 10.5z"></path></svg>
<svg class="sun" aria-hidden="true" viewBox="0 0 24 24"><circle cx="12" cy="12" r="4"></circle><path d="M12 2v2M12 20v2M2 12h2M20 12h2M4.9 4.9l1.4 1.4M17.7 17.7l1.4 1.4M19.1 4.9l-1.4 1.4M6.3 17.7l-1.4 1.4"></path></svg>
</button>`;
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

