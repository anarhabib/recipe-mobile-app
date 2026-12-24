# The website

Plain HTML, made by `build.mjs` with Node 22 and no packages: the first page,
support, account deletion, photo credits, the privacy policy and the terms, a
page for each of our recipes, the pages behind invitation links, and the admin
panel at `/admin` (`public/panel/`, `supabase/README.md`).

```sh
cd web
npm run build   # tests, then the site in web/dist/
```

To look at it, serve `dist/` with any static server. `/r/shah-plov` is
`r/shah-plov.html`; Cloudflare adds the `.html` by itself.

## What is where

- `content/`: the privacy policy and the terms, one file per language.
  **When the app starts to store something new, say so there** and set
  `legalUpdated` in `site.json`.
- `site.json`: the address, the contact email, the App Store and Google
  Play links (null until there is one, the button then says "soon"). The address is also in `lib/core/links/nush_site.dart`.
- `src/`: the page builders. The recipes and their numbers come from
  `assets/seed/recipes.json`, the photos and credits from
  `assets/images/recipes/`. Recipes that users write are never published.
- `public/`: the style, the scripts and the font (a smaller copy of
  `assets/fonts/Onest.ttf`, under the same OFL license).

## Putting it online (Cloudflare Pages, free)

1. Cloudflare dashboard → *Workers & Pages* → *Create* → *Pages* → connect
   this GitHub repository.
2. Project name `nush-app`. Production branch `main`. The project is online at
   `nush-app-cag.pages.dev`: `nush-app.pages.dev` was not free.
3. Root directory `web`, build command `npm run build`, output `dist`.
4. Add the variable `NODE_VERSION` = `22`.
5. A new address, such as an own domain, goes into `site.json` and
   `lib/core/links/nush_site.dart`. `npm test` fails when they differ.
6. When the pages open, switch the links in the app on:
   `update public.feature_flags set enabled = true where key = 'web_links';`

A push to `main` then publishes the site again.

## Before the App Store

- Put the store links into `site.json`.
- Use an email address made for Nush in place of the personal one.
- Make links open the app directly (Universal Links and Android App Links).
  They need `.well-known/apple-app-site-association` with the Apple team id,
  which needs the paid account, and `.well-known/assetlinks.json` with the
  fingerprint of the Android signing key. Until then the page has an "Open in
  the app" button that uses `nush://`.
