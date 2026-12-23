import { languages } from './languages.mjs';

const entities = {
  '&': '&amp;',
  '<': '&lt;',
  '>': '&gt;',
  '"': '&quot;',
  "'": '&#39;',
};

export function escapeHtml(text) {
  return String(text).replace(/[&<>"']/g, (letter) => entities[letter]);
}

/**
 * The same text in every language, one element each. `language.js` and the
 * style sheet show only the visitor's own.
 */
export function said(texts, tag = 'span') {
  return saidHtml(
    Object.fromEntries(
      languages.map((code) => [code, escapeHtml(texts[code])]),
    ),
    tag,
  );
}

/** Like `said`, for texts that are HTML already. */
export function saidHtml(htmls, tag = 'div') {
  return languages
    .map(
      (code) => `<${tag} data-in="${code}" lang="${code}">${htmls[code]}</${tag}>`,
    )
    .join('');
}
