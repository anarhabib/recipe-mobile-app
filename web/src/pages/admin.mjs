import { escapeHtml } from '../html.mjs';

/**
 * The empty frame of the admin panel; `panel/main.js` fills it. The page is
 * open to anyone: the database checks who asks (supabase/README.md).
 */
export function adminPage(site) {
  return `<!doctype html>
<html lang="az">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="robots" content="noindex">
<title>Nush admin</title>
<link rel="icon" href="/icon.svg">
<link rel="stylesheet" href="/panel/panel.css">
</head>
<body data-url="${escapeHtml(site.supabaseUrl)}" data-key="${escapeHtml(site.supabaseKey)}">
<div id="app"></div>
<noscript>Panel üçün JavaScript lazımdır.</noscript>
<script type="module" src="/panel/main.js"></script>
</body>
</html>
`;
}
