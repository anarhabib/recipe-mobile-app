// Changing a waiting recipe. The draft is saved as a whole.
import { button, el } from './dom.js';
import { choice, field, localized, ticks } from './queue_fields.js';
import * as food from './queue_food.js';
import { photoUpload } from './queue_photo_upload.js';

const card = (title, ...children) =>
  el('section', { className: 'card fields' }, el('h2', {}, title), ...children);

function details(recipe, kitchens) {
  return card(
    'Əsas',
    ...localized('Ad', recipe, 'title'),
    choice('Mətbəx', recipe, 'kitchen_id', kitchens),
    field('Vaxt (dəq)', recipe, 'time_minutes', { isNumber: true }),
    field('Porsiya', recipe, 'servings', { isNumber: true }),
    choice('Çətinlik', recipe, 'difficulty', food.difficulties),
  );
}

function addIngredient(recipe, byId, redraw) {
  const options = [...byId.values()].map((item) =>
    el('option', { value: item.name.az }),
  );
  const input = el('input', { placeholder: 'Ərzağın adı' });
  input.setAttribute('list', 'foods');
  const add = () => {
    const item = [...byId.values()].find((one) => one.name.az === input.value);
    if (!item) return;
    recipe.ingredients.push({ ingredient_id: item.id, amount: 1 });
    redraw();
  };

  return el(
    'div',
    { className: 'row' },
    input,
    el('datalist', { id: 'foods' }, ...options),
    button('Əlavə et', add),
  );
}

function ingredients(recipe, byId, redraw) {
  const lines = recipe.ingredients.map((line, index) => {
    const item = byId.get(line.ingredient_id);
    const name = item?.name?.az ?? line.ingredient_id;
    const remove = () => {
      recipe.ingredients.splice(index, 1);
      for (const step of recipe.steps) {
        step.ingredient_ids = step.ingredient_ids?.filter(
          (id) => id !== line.ingredient_id,
        );
      }
      redraw();
    };

    return el(
      'div',
      { className: 'row' },
      field(`${name} (${food.units[item?.unit] ?? '?'})`, line, 'amount', {
        isNumber: true,
      }),
      button('Çıxar', remove),
    );
  });

  return card('Ərzaqlar', ...lines, addIngredient(recipe, byId, redraw));
}

function newIngredients(payload) {
  const fresh = payload.new_ingredients ?? [];

  return fresh.map((item) => {
    item.may_contain ??= [];

    return card(
      `Yeni ərzaq: ${item.name?.az ?? item.id}`,
      ...localized('Ad', item, 'name'),
      ticks('Allergen var', item, 'allergens', food.allergenNames),
      ticks('Ola bilər', item, 'may_contain', food.allergenNames),
    );
  });
}

function steps(recipe, redraw) {
  const cards = recipe.steps.map((step, index) => {
    const remove = () => {
      recipe.steps.splice(index, 1);
      recipe.steps.forEach((one, at) => (one.step_number = at + 1));
      redraw();
    };

    return card(
      `${index + 1}-ci addım`,
      ...localized('Qısa ad', step, 'tag'),
      ...localized('Başlıq', step, 'title'),
      ...localized('Mətn', step, 'text', { isLong: true }),
      button('Addımı çıxar', remove),
    );
  });
  const add = () => {
    recipe.steps.push({
      step_number: recipe.steps.length + 1,
      timer_seconds: null,
      ingredient_ids: [],
    });
    redraw();
  };

  return [...cards, button('Addım əlavə et', add)];
}

function credits(payload, redraw) {
  payload.source ??= {};
  payload.photo ??= {};

  return [
    card(
      'Resept mənbəyi',
      field('Ad', payload.source, 'name'),
      field('Link (https)', payload.source, 'url'),
      field('Lisenziya', payload.source, 'license'),
    ),
    card(
      'Şəkil',
      photoUpload(payload, redraw),
      field('Şəklin ünvanı (https)', payload.photo, 'url'),
      field('Müəllif', payload.photo, 'author'),
      field('Şəkildə nə dəyişdirilib', payload.photo, 'changes'),
      field('Lisenziya', payload.photo, 'license'),
      field('Orijinal link (https)', payload.photo, 'source_url'),
    ),
  ];
}

export function editView(payload, { byId, kitchens }) {
  const box = el('div', { className: 'detail' });
  const redraw = () =>
    box.replaceChildren(
      details(payload.recipe, kitchens),
      ingredients(payload.recipe, byId, redraw),
      ...newIngredients(payload),
      ...steps(payload.recipe, redraw),
      ...credits(payload, redraw),
    );
  redraw();

  return box;
}
