import { cpSync, mkdirSync, readFileSync, rmSync, writeFileSync } from 'node:fs';

import { photoFolder, readCatalog } from './src/catalog.mjs';
import { adminPage } from './src/pages/admin.mjs';
import { creditsPage } from './src/pages/credits.mjs';
import { deleteAccountPage } from './src/pages/delete-account.mjs';
import { homePage } from './src/pages/home.mjs';
import { legalPage } from './src/pages/legal.mjs';
import { familyPage, invitePage, notFoundPage } from './src/pages/links.mjs';
import { recipePage } from './src/pages/recipe.mjs';
import { supportPage } from './src/pages/support.mjs';

/** Writes the whole site into `dist/`. `--draft` allows a missing email. */
function build() {
  const site = JSON.parse(readFileSync(new URL('site.json', import.meta.url)));
  const isDraft = process.argv.includes('--draft');
  if (!site.contactEmail && !isDraft) {
    throw new Error('site.json has no contactEmail. The privacy policy needs one.');
  }

  const dist = new URL('dist/', import.meta.url);
  rmSync(dist, { recursive: true, force: true });
  mkdirSync(new URL('r/', dist), { recursive: true });
  cpSync(new URL('public/', import.meta.url), dist, { recursive: true });

  const recipes = readCatalog();
  const pages = {
    admin: adminPage(site),
    index: homePage(site, recipes),
    privacy: legalPage(site, 'privacy'),
    terms: legalPage(site, 'terms'),
    invite: invitePage(site),
    family: familyPage(site),
    404: notFoundPage(site),
    support: supportPage(site),
    'delete-account': deleteAccountPage(site),
    credits: creditsPage(site, recipes),
  };
  for (const recipe of recipes) {
    pages[`r/${recipe.id}`] = recipePage(site, recipe);
    cpSync(
      new URL(recipe.image, photoFolder),
      new URL(`photos/${recipe.image}`, dist),
    );
  }
  for (const [name, html] of Object.entries(pages)) {
    writeFileSync(new URL(`${name}.html`, dist), html);
  }

  console.log(`${Object.keys(pages).length} pages in dist/`);
}

build();
