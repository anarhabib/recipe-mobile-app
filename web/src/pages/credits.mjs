import { escapeHtml, said } from '../html.mjs';
import { page } from '../layout.mjs';
import { texts } from '../texts.mjs';

import { sidePage } from './side.mjs';

/** Every dish photo with its author and licence, as the licences ask. */
export function creditsPage(site, recipes) {
  const link = ({ href, text }) => `<a href="${escapeHtml(href)}" rel="noopener">${escapeHtml(text)}</a>`;
  const rows = recipes.map(
    ({ title, credit }) =>
      `<li><b>${said(title)}</b><span>${link(credit.original)}, ${escapeHtml(credit.author)}, ${link(credit.license)}</span></li>`,
  );

  return page({
    site,
    path: '/credits',
    title: `${texts.photoAuthors.az} · Nush`,
    description: texts.creditsText.az,
    body: sidePage({
      light: texts.creditsLight,
      bold: texts.creditsBold,
      lead: texts.creditsText,
      content: `<section class="glass panel"><ul class="credits">${rows.join('')}</ul></section>`,
    }),
  });
}
