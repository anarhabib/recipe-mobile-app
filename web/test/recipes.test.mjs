import assert from 'node:assert/strict';
import { test } from 'node:test';

import { amountText } from '../src/amounts.mjs';
import { readCatalog } from '../src/catalog.mjs';
import { languages } from '../src/languages.mjs';
import { perServing } from '../src/nutrition.mjs';

const recipes = readCatalog();

test('counts a serving like the app', () => {
  const rice = {
    id: 'rice',
    grams_per_unit: 50,
    calories_per_100g: 360,
    protein: 7,
    carbs: 80,
    fat: 1,
  };
  const recipe = {
    id: 'bowl',
    servings: 2,
    ingredients: [{ ingredient_id: 'rice', amount: 4 }],
  };

  assert.deepEqual(perServing(recipe, new Map([['rice', rice]])), {
    calories: 360,
    protein: 7,
    carbs: 80,
    fat: 1,
  });
});

test('every recipe has its photo credit, kitchen and calories', () => {
  assert.ok(recipes.length >= 106);
  for (const recipe of recipes) {
    assert.ok(recipe.credit.author, recipe.id);
    assert.ok(recipe.kitchen, recipe.id);
    assert.ok(recipe.nutrition.calories > 0, recipe.id);
  }
});

test('every amount has words in every language', () => {
  for (const { lines } of recipes) {
    for (const { food, amount } of lines) {
      for (const code of languages) {
        assert.doesNotMatch(amountText(amount, food.unit, code), /undefined/);
      }
    }
  }
});

test('writes amounts with the right plural', () => {
  assert.equal(amountText(1, 'clove', 'ru'), '1 зубчик');
  assert.equal(amountText(3, 'clove', 'ru'), '3 зубчика');
  assert.equal(amountText(0.5, 'sheet', 'ru'), '0,5 листа');
  assert.equal(amountText(2, 'piece', 'en'), '2 pcs');
  assert.equal(amountText(400, 'g', 'az'), '400 q');
});
