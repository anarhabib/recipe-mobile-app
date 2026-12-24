import assert from 'node:assert/strict';
import { createHash } from 'node:crypto';
import { readFileSync } from 'node:fs';
import { test } from 'node:test';

import { challengeOf, newVerifier } from '../public/panel/pkce.js';
import { adminPage } from '../src/pages/admin.mjs';

const site = JSON.parse(readFileSync(new URL('../site.json', import.meta.url)));
const headers = readFileSync(
  new URL('../public/_headers', import.meta.url),
  'utf8',
);

test('the sign-in challenge is the hash of the secret', async () => {
  const verifier = newVerifier();
  const expected = createHash('sha256').update(verifier).digest('base64url');

  assert.equal(await challengeOf(verifier), expected);
});

test('every sign-in gets its own secret', () => {
  assert.match(newVerifier(), /^[\w-]{43}$/);
  assert.notEqual(newVerifier(), newVerifier());
});

test('the panel is hidden from search and gets only the public key', () => {
  const page = adminPage(site);

  assert.match(page, /noindex/);
  assert.match(site.supabaseKey, /^sb_publishable_/);
  assert.ok(page.includes(site.supabaseKey));
});

test('the panel may talk only to the database of site.json', () => {
  const rule = headers.slice(headers.indexOf('/admin*'));

  assert.ok(rule.includes(`connect-src ${site.supabaseUrl};`));
});
