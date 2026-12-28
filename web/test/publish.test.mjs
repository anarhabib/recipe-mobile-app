import assert from 'node:assert/strict';
import { test } from 'node:test';

import { sizeWithin } from '../public/panel/photo_files.js';

test('a wide photo gets a 720 long side', () => {
  assert.deepEqual(sizeWithin(1024, 768, 720), { width: 720, height: 540 });
});

test('a tall photo gets a 720 long side', () => {
  assert.deepEqual(sizeWithin(768, 1024, 720), { width: 540, height: 720 });
});

test('a small photo is never made bigger', () => {
  assert.deepEqual(sizeWithin(500, 300, 720), { width: 500, height: 300 });
});
