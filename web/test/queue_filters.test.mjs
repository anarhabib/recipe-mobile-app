import assert from 'node:assert/strict';
import test from 'node:test';

import { missingOf } from '../public/panel/queue_filters.js';

const complete = {
  photo: 'https://example.com/a.jpg',
  has_recipe: true,
  recipe_problem: null,
  photo_problem: null,
};

test('a complete recipe lacks nothing', () => {
  assert.deepEqual(missingOf(complete), []);
});

test('it says what the recipe and the photo lack', () => {
  const item = { ...complete, photo: null, has_recipe: false };

  assert.deepEqual(missingOf(item), ['Resept yoxdur', 'Şəkil yoxdur']);
  assert.deepEqual(
    missingOf({ ...complete, recipe_problem: 'kitchen', photo_problem: 'link' }),
    ['Mətbəx tanınmır', 'Şəkil linki yoxdur'],
  );
});
