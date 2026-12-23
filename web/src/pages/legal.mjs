import { readFileSync } from 'node:fs';

import { saidHtml } from '../html.mjs';
import { inEach } from '../languages.mjs';
import { page } from '../layout.mjs';
import { markdownToHtml } from '../markdown.mjs';
import { texts } from '../texts.mjs';

/** The page `name`, `privacy` or `terms`, from its texts in `content/`. */
export function legalPage(site, name) {
  const htmls = inEach((code) => {
    const file = new URL(`../../content/${name}.${code}.md`, import.meta.url);

    return markdownToHtml(
      readFileSync(file, 'utf8')
        .replaceAll('{updated}', dateText(site.legalUpdated, code))
        .replaceAll('{email}', site.contactEmail ?? 'no-address-yet'),
    );
  });

  return page({
    site,
    path: `/${name}`,
    title: `${texts[name].az} · Nush`,
    description: texts.tagline.az,
    body: `<article class="legal glass">${saidHtml(htmls)}</article>`,
  });
}

function dateText(day, language) {
  return new Intl.DateTimeFormat(language, {
    dateStyle: 'long',
    timeZone: 'UTC',
  }).format(new Date(`${day}T00:00:00Z`));
}
