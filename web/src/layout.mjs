import { escapeHtml, said } from './html.mjs';
import { footer, header } from './frame.mjs';
import { storeButtons } from './stores.mjs';
import { twoLine } from './parts.mjs';
import { texts } from './texts.mjs';

/**
 * A whole page. `title` and `description` are what a link preview shows, so
 * they are in Azerbaijani; `path` is the page's own address.
 */
export function page({ site, path, title, description, image, body, scripts = [], isPrivate = false }) {
  const address = site.url + path;
  const picture = `${site.url}${image ?? '/icon-512.png'}`;

  return `<!doctype html>
<html lang="az" data-lang="az">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>${escapeHtml(title)}</title>
<meta name="description" content="${escapeHtml(description)}">
${isPrivate ? '<meta name="robots" content="noindex">' : `<link rel="canonical" href="${escapeHtml(address)}">`}
<meta property="og:type" content="website">
<meta property="og:site_name" content="Nush">
<meta property="og:title" content="${escapeHtml(title)}">
<meta property="og:description" content="${escapeHtml(description)}">
<meta property="og:image" content="${escapeHtml(picture)}">
${isPrivate ? '' : `<meta property="og:url" content="${escapeHtml(address)}">`}
<meta name="twitter:card" content="${image ? 'summary_large_image' : 'summary'}">
<meta name="color-scheme" content="light dark">
<meta name="theme-color" content="#F4F5F1" media="(prefers-color-scheme: light)">
<meta name="theme-color" content="#12160D" media="(prefers-color-scheme: dark)">
<link rel="icon" href="/icon.svg" type="image/svg+xml">
<link rel="apple-touch-icon" href="/icon-512.png">
<link rel="preload" href="/onest.woff2" as="font" type="font/woff2" crossorigin>
<link rel="stylesheet" href="/styles.css">
<link rel="stylesheet" href="/site.css">
<link rel="stylesheet" href="/dark.css">
<script src="/language.js"></script>
<script src="/loader.js" defer></script>
${scripts.map((script) => `<script src="/${script}" defer></script>`).join('\n')}
</head>
<body>
${header()}
<main>
${body}
</main>
${footer(site)}
</body>
</html>
`;
}

/**
 * The button that opens the app. A page can't ask whether the app is there,
 * so `open_app.js` shows the line under it when the page is still open after
 * a tap.
 */
export function openButton(site, appLink) {
  const href = appLink ? ` href="${escapeHtml(appLink)}"` : '';

  return `<div class="open">
<a class="button" data-open${href}>${said(texts.openInApp)}<i aria-hidden="true">→</i></a>
<div class="no-app" data-no-app hidden role="status"><p>${said(texts.noApp)}</p>${storeButtons(site)}</div>
</div>`;
}

export function twoLineTitle(light, bold) {
  return twoLine('h1', light, bold);
}
