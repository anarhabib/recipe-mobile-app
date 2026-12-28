import { assertEquals, assertThrows } from '@std/assert';

import { checkedAnswer } from './answers.ts';
import type { Catalog } from './catalog.ts';
import { Problem } from './problem.ts';
import { questionFor } from './questions.ts';
import { readAsked } from './request.ts';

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
    missing: ['unicorn'],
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

Deno.test('only a JPEG is read as a photo', async () => {
  const send = (body: BodyInit) =>
    readAsked(new Request('https://nush.test', { method: 'POST', body }));

  const jpeg = new Uint8Array([0xff, 0xd8, 0xff, 0xe0]);
  assertEquals((await send(jpeg)).photo, jpeg);
  let code = '';
  await send('not a photo').catch((problem) => code = problem.code);
  assertEquals(code, 'bad_request');
});

Deno.test('a food we do not have is named, never swapped', () => {
  const answer = checkedAnswer('plate_photo', {
    is_food: true,
    recipe_id: '',
    portion: 1,
    name: 'Sushi',
    lines: [],
    missing: ['  Nori ', 'Nori', '', 7],
  }, catalog);

  assertEquals(answer.lines, []);
  assertEquals(answer.missing, ['Nori']);
});

Deno.test('a correction carries the photo, the note and the lines', async () => {
  const request = new Request('http://x', {
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: JSON.stringify({
      photo: btoa('\xff\xd8\xff\xe0'),
      note: ' no sauce ',
      lines: [{ ingredient_id: 'eggs', grams: 50.4 }],
    }),
  });

  const { photo, fix } = await readAsked(request);

  assertEquals(photo.length, 4);
  assertEquals(fix, {
    note: 'no sauce',
    lines: [{ ingredient_id: 'eggs', grams: 50 }],
  });
  const { text } = questionFor('plate_photo', catalog, 'en', fix);
  assertEquals(text.includes('eggs: 50 g'), true);
  assertEquals(text.includes('"no sauce"'), true);
});
