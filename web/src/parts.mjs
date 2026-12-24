import { escapeHtml, said, saidHtml } from './html.mjs';
import { inEach } from './languages.mjs';
import { texts } from './texts.mjs';

/** A heading in two weights: a light line, then a bold one. */
export function twoLine(tag, light, bold) {
  return `<${tag}><small>${said(light)}</small>${said(bold)}</${tag}>`;
}

/** Questions that open on a tap. The first one starts open. */
export function questions(items) {
  const rows = items.map(
    ([question, answer], index) => `<details class="glass"${index === 0 ? ' open' : ''}>
<summary>${said(question)}<span aria-hidden="true">+</span></summary>
<p>${said(answer)}</p>
</details>`,
  );

  return `<div class="questions">${rows.join('')}</div>`;
}

export function mailButton(site, label, subject) {
  const query = subject ? `?subject=${encodeURIComponent(subject)}` : '';
  const href = `mailto:${site.contactEmail ?? ''}${query}`;

  return `<a class="button" href="${escapeHtml(href)}">${said(label)}<i aria-hidden="true">→</i></a>`;
}

export function textList(items) {
  return `<ul class="rows">${items.map((item) => `<li>${said(item)}</li>`).join('')}</ul>`;
}

/** The same address with a `{email}` link, in every language. */
export function contactLine(site) {
  const email = escapeHtml(site.contactEmail ?? '');

  return saidHtml(
    inEach((code) => `${escapeHtml(texts.contactText[code])} <a href="mailto:${email}">${email}</a>`),
    'p',
  );
}
