import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { test } from 'node:test';

import { amountText, teaspoonGrams } from '../public/panel/queue_amount.js';

const app = readFileSync(
  new URL(
    '../../lib/features/recipes/domain/services/teaspoon_weights.dart',
    import.meta.url,
  ),
  'utf8',
);

test('the panel has the same teaspoon weights as the app', () => {
  const found = [...app.matchAll(/^ {2}'([a-z-]+)': ([\d.]+),/gm)];
  const inApp = Object.fromEntries(
    found.map(([, id, grams]) => [id, Number(grams)]),
  );

  assert.deepEqual(teaspoonGrams, inApp);
});

test('amounts are written as the app writes them', () => {
  assert.equal(amountText(0.75, 'piece'), '3/4 ədəd');
  assert.equal(amountText(1.5, 'clove'), '1\u00a01/2 diş');
  assert.equal(amountText(0.15, 'piece'), '1/4 ədəd');
  assert.equal(amountText(0.33, 'tbsp'), '1 çay qaşığı');
  assert.equal(amountText(3.6, 'tbsp'), '3\u00a01/2 xörək qaşığı');
  assert.equal(amountText(1, 'g', 'black-pepper'), '1/2 çay qaşığı');
  assert.equal(amountText(0.4, 'g', 'saffron'), 'bir çimdik');
  assert.equal(amountText(0.1, 'g', 'salt'), 'bir çimdik');
  assert.equal(amountText(6, 'g', 'salt'), '6 q');
  assert.equal(amountText(2, 'g', 'sumac'), '2 q');
});
