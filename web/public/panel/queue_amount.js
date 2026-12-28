// An amount as a cook measures it, the same way as the app:
// lib/features/recipes/domain/services/kitchen_measure.dart. Only the words
// change; the stored number stays.

/** Grams in one teaspoon, as in teaspoon_weights.dart. */
export const teaspoonGrams = {
  salt: 6,
  'black-pepper': 2.3,
  'white-pepper': 2.4,
  cayenne: 1.8,
  paprika: 2.3,
  'chili-powder': 2.7,
  cumin: 2.1,
  cinnamon: 2.6,
  nutmeg: 2.2,
  allspice: 1.9,
  cloves: 2.1,
  cardamom: 2,
  'coriander-seeds': 1.8,
  'ground-ginger': 1.8,
  turmeric: 3,
  'curry-powder': 2,
  'garlic-powder': 3.1,
  'dried-oregano': 1,
  'dried-thyme': 1,
  'dried-basil': 0.7,
  'dried-mint': 0.5,
  'dried-rosemary': 1.2,
  saffron: 0.7,
  sugar: 4.2,
  'baking-soda': 4.6,
  'baking-powder': 4.6,
  'dry-yeast': 4,
  'vanilla-extract': 4.2,
  'olive-oil': 4.5,
  'sunflower-oil': 4.5,
  'sesame-oil': 4.5,
  'rapeseed-oil': 4.5,
  'corn-oil': 4.5,
  'coconut-oil': 4.5,
};

const counted = {
  piece: 'ədəd',
  sheet: 'vərəq',
  tbsp: 'xörək qaşığı',
  clove: 'diş',
};

const fractions = ['', '1/4', '1/2', '3/4'];

const written = (value) => value.toLocaleString('az-AZ');

/** To the nearest quarter, such as `1 1/2`; never zero. */
function quarters(value) {
  if (value <= 0) return '0';

  const count = Math.max(1, Math.round(value * 4));
  const part = fractions[count % 4];
  const whole = Math.floor(count / 4);
  if (!part) return written(whole);

  return whole ? `${whole}\u00a0${part}` : part;
}

/** A third or a sixth of a tablespoon has no spoon of its own. */
function isOddPart(value) {
  if (value <= 0 || value >= 1) return false;

  return Math.abs(value - Math.round(value * 4) / 4) > 0.049;
}

const teaspoons = (count) => `${quarters(count)} çay qaşığı`;

function grams(value, id) {
  const perTeaspoon = teaspoonGrams[id];
  if (!perTeaspoon || value <= 0 || value >= 5) return `${written(value)} q`;

  const count = value / perTeaspoon;
  const isPinch = count < 0.125 || (id === 'saffron' && value < 1);

  return isPinch ? 'bir çimdik' : teaspoons(count);
}

export function amountText(value, unit, id) {
  if (unit === 'g') return grams(value, id);
  if (unit === 'tbsp' && isOddPart(value)) return teaspoons(value * 3);

  return `${quarters(value)} ${counted[unit] ?? ''}`.trim();
}
