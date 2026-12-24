import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { test } from 'node:test';

import { readCatalog } from '../src/catalog.mjs';
import { markdownToHtml } from '../src/markdown.mjs';
import { creditsPage } from '../src/pages/credits.mjs';
import { deleteAccountPage } from '../src/pages/delete-account.mjs';
import { homePage } from '../src/pages/home.mjs';
import { legalPage } from '../src/pages/legal.mjs';
import { recipePage } from '../src/pages/recipe.mjs';
import { supportPage } from '../src/pages/support.mjs';
import { texts } from '../src/texts.mjs';

const site = {
  url: 'https://example.com',
  contactEmail: 'hello@example.com',
  appStoreUrl: null,
  legalUpdated: '2026-12-23',
};

test('every text is there in every language', () => {
  for (const [name, text] of Object.entries(texts)) {
    assert.deepEqual(Object.keys(text), ['az', 'ru', 'en'], name);
    assert.ok(Object.values(text).every(Boolean), name);
  }
});

test('a recipe page opens the app and has a link preview', () => {
  const plov = readCatalog().find((recipe) => recipe.id === 'shah-plov');
  const html = recipePage(site, plov);

  assert.match(html, /href="nush:\/\/r\/shah-plov"/);
  assert.match(
    html,
    /og:image" content="https:\/\/example\.com\/photos\/shah-plov\.jpg"/,
  );
  assert.match(html, new RegExp(Math.round(plov.nutrition.calories)));
});

test('the privacy policy has the date and the address filled in', () => {
  for (const name of ['privacy', 'terms']) {
    const html = legalPage(site, name);

    assert.doesNotMatch(html, /\{(updated|email)\}/);
    assert.equal(html.match(/mailto:hello@example\.com">hello/g).length, 3);
    assert.match(html, /23 dekabr 2026/);
  }
});

test('the new pages have every part and nothing inline', () => {
  const recipes = readCatalog();
  const pages = [
    homePage(site, recipes),
    supportPage(site),
    deleteAccountPage(site),
    creditsPage(site, recipes),
  ];

  for (const html of pages) {
    assert.doesNotMatch(html, /undefined| style=|<style/);
    assert.match(html, /href="\/delete-account"/);
  }
  assert.match(pages[0], /id="suallar"/);
  assert.match(pages[0], /Google Play/);
  assert.equal(pages[3].match(/<li>/g).length, recipes.length);
});

test('Markdown escapes HTML and only links to safe addresses', () => {
  const html = markdownToHtml('<b>x</b> [a](javascript:alert) [b](/terms)');

  assert.doesNotMatch(html, /<b>x|href="javascript/);
  assert.match(html, /<a href="\/terms">b<\/a>/);
});

test('the app and the site use the same address', () => {
  const read = (path) => readFileSync(new URL(path, import.meta.url), 'utf8');
  const host = /host = '([^']+)'/.exec(read('../../lib/core/links/nush_site.dart'))[1];

  assert.equal(JSON.parse(read('../site.json')).url, `https://${host}`);
});
