import { escapeHtml } from './html.mjs';

function inline(text) {
  return escapeHtml(text)
    .replace(/\*\*(.+?)\*\*/g, '<strong>$1</strong>')
    .replace(/\[([^\]]+)\]\(((?:https:|mailto:|\/)[^)\s]*)\)/g, '<a href="$2">$1</a>');
}

function block(text) {
  if (text.startsWith('## ')) return `<h2>${inline(text.slice(3))}</h2>`;
  if (text.startsWith('# ')) return `<h1>${inline(text.slice(2))}</h1>`;
  if (!text.startsWith('- ')) return `<p>${inline(text.replaceAll('\n', ' '))}</p>`;

  const items = text.slice(2).split('\n- ');

  return `<ul>${items.map((item) => `<li>${inline(item)}</li>`).join('')}</ul>`;
}

/**
 * The little Markdown that the texts in `content/` use: headings,
 * paragraphs, lists, bold and links.
 */
export function markdownToHtml(markdown) {
  return markdown
    .trim()
    .split(/\n{2,}/)
    .map(block)
    .join('\n');
}
