// Reading a waiting recipe: what to check first, then everything else.
import { el, tag } from './dom.js';
import { amountText } from './queue_amount.js';
import * as food from './queue_food.js';

const card = (title, ...children) =>
  el('section', { className: 'card' }, el('h2', {}, title), ...children);

const number = (value, digits) =>
  value === null ? '?' : value.toFixed(digits).replace('.', ',');

function warnings({ recipe }, byId) {
  const found = food.doubts(recipe, byId);
  if (!found.length) return null;

  const items = found.map(([name, text]) =>
    el('li', {}, el('b', {}, name), `: ${text}`),
  );
  const box = card('Əvvəl bunu yoxla', el('ul', {}, ...items));
  box.classList.add('warnbox');

  return box;
}

const legend =
  'Yaşıl: ərzaqda bu allergen var. Sarı: bəzi markalarda ola bilər, ' +
  'yoxla. İşarəsiz: bilinən allergen yoxdur.';

function ingredientRow(line, byId) {
  const item = byId.get(line.ingredient_id);
  const maybe = item?.may_contain?.length
    ? tag(`Allergen ola bilər: ${food.names(item.may_contain)}`, true)
    : null;
  const sure = item?.allergens?.length
    ? tag(`Allergen var: ${food.names(item.allergens)}`)
    : null;
  const unknown = Array.isArray(item?.allergens)
    ? null
    : tag('Allergen yoxlanmayıb', true);
  const amount = amountText(line.amount, item?.unit, line.ingredient_id);

  return el(
    'div',
    { className: 'row slim' },
    el('strong', {}, item?.name?.az ?? line.ingredient_id),
    el('span', { className: 'amount' }, amount),
    el('span', { className: 'tags' }, ...[sure, maybe, unknown]),
  );
}

function steps(recipe, language) {
  const items = recipe.steps.map((step) =>
    el(
      'li',
      {},
      el('b', {}, step.title[language] ?? ''),
      el('p', {}, step.text[language] ?? ''),
    ),
  );

  return card(`Hazırlanması (${recipe.time_minutes} dəq)`, el('ol', {}, ...items));
}

function nutrition(recipe, byId) {
  const values = [
    ['Kalori', 'calories_per_100g', 0, ''],
    ['Zülal', 'protein', 1, ' q'],
    ['Karbohidrat', 'carbs', 1, ' q'],
    ['Yağ', 'fat', 1, ' q'],
    ['Doymuş yağ', 'saturates', 1, ' q'],
    ['Şəkər', 'sugars', 1, ' q'],
    ['Duz', 'salt', 1, ' q'],
  ];
  const boxes = values.map(([label, key, digits, unit]) => {
    const value = number(food.perServing(recipe, byId, key), digits);

    return el(
      'div',
      { className: 'mini' },
      el('span', {}, label),
      el('b', {}, value + unit),
    );
  });

  return card('Qida dəyəri (1 porsiya)', el('div', { className: 'minis' }, ...boxes));
}

function link(url, label) {
  const isSafe = url?.startsWith('https://');

  return isSafe
    ? el('a', { className: 'open', href: url, target: '_blank', rel: 'noopener' }, label)
    : null;
}

export function recipeView(payload, byId, language) {
  const { recipe, source = {}, optional_ingredients: optional = [] } = payload;
  const without = optional.map((id) => byId.get(id)?.name?.az ?? id);

  return [
    warnings(payload, byId),
    card(
      `Ərzaqlar (${recipe.servings} porsiya)`,
      el('p', { className: 'legend' }, legend),
      ...recipe.ingredients.map((line) => ingredientRow(line, byId)),
    ),
    without.length ? card('Onsuz hazırlamaq olar (təklif)', el('p', {}, without.join(', '))) : null,
    steps(recipe, language),
    nutrition(recipe, byId),
    card(
      'Resept mənbəyi',
      el('p', {}, `${source.name ?? 'Yazılmayıb'} · ${source.license ?? 'lisenziya yazılmayıb'}`),
      link(source.url, 'Mənbəyə bax'),
    ),
  ];
}

export function photoView({ photo = {} }) {
  if (!photo.url) {
    const text = photo.without
      ? 'Şəkilsizdir: tətbiqdə illüstrasiya görünür.'
      : 'Şəkil yoxdur.';

    return [el('section', { className: 'card' }, el('p', {}, text))];
  }

  const image = photo.url?.startsWith('https://')
    ? el('img', { className: 'photo', src: photo.url, alt: '' })
    : el('p', {}, 'Şəklin ünvanı https ilə başlamalıdır.');
  const fact = (label, value) =>
    el('p', {}, el('b', {}, `${label}: `), value || 'yazılmayıb');

  return [
    el(
      'section',
      { className: 'card' },
      image,
      el('p', {}, 'Tətbiqdə görünəcək şəkil budur.'),
      fact('Müəllif', photo.own ? 'özümüz' : photo.author),
      fact('Lisenziya', photo.license),
      fact('Dəyişiklik', photo.changes || 'qeyd yoxdur'),
      fact('AI redaktəsi', photo.ai_edited ? 'var' : 'yoxdur'),
      link(photo.source_url, 'Orijinala bax'),
    ),
  ];
}
