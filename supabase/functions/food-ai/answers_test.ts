import { assertEquals, assertThrows } from '@std/assert';

import { checkedAnswer } from './answers.ts';
import { type Catalog, without } from './catalog.ts';
import { Problem } from './problem.ts';
import { questionFor } from './questions.ts';
import { readRequest } from './request.ts';

const catalog: Catalog = {
  ingredients: [
    { id: 'cooked-buckwheat', name: 'Cooked buckwheat' },
    { id: 'eggs', name: 'Eggs' },
    { id: 'tomato', name: 'Tomato' },
  ],
  recipes: [{ id: 'shah-plov', name: 'Shah plov' }],
  pantryIds: new Set(['eggs', 'tomato']),
};

Deno.test('a plate keeps known ids and grams, and no calories', () => {
  const answer = checkedAnswer('plate_photo', {
    is_food: true,
    recipe_id: 'pizza',
    portion: 1.3,
    name: '  Qarabaşaq \n və yumurta ',
    calories: 900,
    lines: [
      { ingredient_id: 'cooked-buckwheat', grams: 180.4, calories: 500 },
      { ingredient_id: 'eggs', grams: 50 },
      { ingredient_id: 'eggs', grams: 50 },
      { ingredient_id: 'unicorn', grams: 50 },
      { ingredient_id: 'tomato', grams: -5 },
    ],
  }, catalog);

  assertEquals(answer, {
    recipe_id: null,
    portion: 1.5,
    name: 'Qarabaşaq və yumurta',
    lines: [
      { ingredient_id: 'cooked-buckwheat', grams: 180 },
      { ingredient_id: 'eggs', grams: 100 },
    ],
  });
});

Deno.test('one of our dishes passes without lines', () => {
  const answer = checkedAnswer('plate_photo', {
    is_food: true,
    recipe_id: 'shah-plov',
    portion: 9,
    name: 'Şah plov',
    lines: [],
  }, catalog);

  assertEquals(answer.recipe_id, 'shah-plov');
  assertEquals(answer.portion, 3);
});

Deno.test('a photo without food is not found', () => {
  const noFood = { is_food: false, recipe_id: '', portion: 1, lines: [] };

  const problem = assertThrows(
    () => checkedAnswer('plate_photo', noFood, catalog),
    Problem,
  );
  assertEquals(problem.code, 'not_found');
});

Deno.test('a fridge gives only what My pantry has, each once', () => {
  const answer = checkedAnswer('fridge_photo', {
    ingredient_ids: ['eggs', 'eggs', 'cooked-buckwheat', 7, 'tomato'],
  }, catalog);

  assertEquals(answer, {
    ingredient_ids: ['eggs', 'tomato'],
    unsure_ids: [],
  });
});

Deno.test('an idea needs a name, two ingredients and steps', () => {
  const idea = {
    name: 'Pomidorlu yumurta',
    servings: 9,
    lines: [
      { ingredient_id: 'eggs', grams: 100 },
      { ingredient_id: 'tomato', grams: 200 },
    ],
    steps: ['Pomidoru bişir.', ' '],
  };

  const answer = checkedAnswer('pantry_idea', idea, catalog);
  assertEquals(answer.servings, 4);
  assertEquals(answer.steps, ['Pomidoru bişir.']);
  assertThrows(
    () => checkedAnswer('pantry_idea', { ...idea, lines: [] }, catalog),
    Problem,
  );
});

Deno.test('the idea is asked with what is at home first', () => {
  const { text } = questionFor('pantry_idea', catalog, 'ru', ['eggs']);

  assertEquals(text.includes('AT HOME\neggs: Eggs\n'), true);
  assertEquals(text.includes('OTHERS\ntomato: Tomato\n'), true);
  assertEquals(text.includes('in Russian'), true);
});

Deno.test('what the user avoids is never offered to the AI', () => {
  const allowed = without(catalog, ['eggs']);
  const { text } = questionFor('pantry_idea', allowed, 'az', ['eggs']);

  assertEquals(text.includes('eggs:'), false);
});

Deno.test('an idea with food that was not offered is refused', () => {
  const idea = {
    name: 'Pomidorlu yumurta',
    servings: 1,
    lines: [
      { ingredient_id: 'tomato', grams: 200 },
      { ingredient_id: 'eggs', grams: 100 },
    ],
    steps: ['Bişir.'],
  };

  assertThrows(
    () => checkedAnswer('pantry_idea', idea, without(catalog, ['eggs'])),
    Problem,
  );
});

Deno.test('the ids to avoid are read', async () => {
  const body = JSON.stringify({
    ingredient_ids: ['eggs'],
    avoid_ids: ['tomato', 7],
  });
  const asked = await readRequest(
    'pantry_idea',
    new Request('https://nush.test', { method: 'POST', body }),
  );

  assertEquals(asked.avoidIds, ['tomato']);
});

Deno.test('only a JPEG is read as a photo', async () => {
  const send = (body: BodyInit) =>
    readRequest(
      'plate_photo',
      new Request('https://nush.test', { method: 'POST', body }),
    );

  const jpeg = new Uint8Array([0xff, 0xd8, 0xff, 0xe0]);
  assertEquals((await send(jpeg)).photo, jpeg);
  let code = '';
  await send('not a photo').catch((problem) => code = problem.code);
  assertEquals(code, 'bad_request');
});
