// One waiting recipe: first the recipe, then its photo.
import { call } from './api.js';
import { button, el } from './dom.js';
import { addPhoto } from './queue_add_photo.js';
import { decisions } from './queue_actions.js';
import { editView } from './queue_edit.js';
import * as food from './queue_food.js';
import { photoView, recipeView } from './queue_view.js';

let language = 'az';

function stepOf(item) {
  return item.recipe_status === 'approved' ? 'photo' : 'recipe';
}

function head(item, part, kitchens) {
  const { recipe } = item.payload;
  const stepper = el(
    'div',
    { className: 'stepper' },
    el('span', { className: part === 'recipe' ? 'on' : 'done' }, '1 Resept'),
    el('span', { className: part === 'photo' ? 'on' : '' }, '2 Şəkil'),
  );
  const facts = [
    recipe.title?.en,
    `Mətbəx: ${kitchens[recipe.kitchen_id] ?? recipe.kitchen_id}`,
    food.difficulties[recipe.difficulty],
    ...(recipe.diets ?? []).map((diet) => food.diets[diet] ?? diet),
  ];

  return el(
    'div',
    { className: 'head' },
    el(
      'div',
      {},
      el('h1', {}, recipe.title?.az ?? item.id),
      el('small', {}, facts.filter(Boolean).join(' · ')),
    ),
    stepper,
  );
}

function editor(item, lookups, reload, close) {
  const draft = structuredClone(item.payload);
  const failed = el('p', { className: 'problem' });
  const save = async () => {
    try {
      await call('admin_queue_save', { p_id: item.id, p_payload: draft });
      close();
    } catch (error) {
      console.error(error);
      failed.textContent =
        'Yadda saxlanmadı. Təsdiqlənmiş hissə natamam qala bilməz.';
    }
  };

  return [
    editView(draft, lookups),
    failed,
    el('div', { className: 'actions bar' }, button('Ləğv et', close), button('Yadda saxla', save, true)),
  ];
}

function languageTabs(reload) {
  const tabs = food.languages.map((code) =>
    button(code.toUpperCase(), () => {
      language = code;
      reload();
    }, code === language),
  );

  return el('div', { className: 'actions start' }, ...tabs);
}

export async function detail(id, options) {
  const { reload, isEditing, setEditing, isPublished } = options;
  const item = await call('admin_queue_item', { p_id: id });
  if (!item) return [];
  const byId = await food.foodOf(item.payload);
  const kitchens = await food.kitchensOf(item.payload);
  const part = stepOf(item);
  const edit = (value) => () => {
    setEditing(value);
    reload();
  };
  if (isEditing) {
    const lookups = { byId, kitchens };

    return [head(item, part, kitchens), ...editor(item, lookups, reload, edit(false))];
  }

  // What is in the app is only read here, except a photo that it lacks.
  const hasNoPhoto = !item.payload.photo?.url;
  const later = isPublished && hasNoPhoto ? addPhoto(item, reload) : null;
  // A missing photo has its own button, so it isn't shown as a problem.
  const issue = item[`${part}_problem`];
  const isNoted = isPublished || issue === 'photo';
  const problem = isNoted ? null : food.problems[issue];
  const change = isPublished
    ? null
    : el('div', { className: 'actions start' }, button('Redaktə et', edit(true)));
  const bar = isPublished
    ? null
    : el('div', { className: 'actions bar' }, ...decisions(item, part, reload));
  const views =
    part === 'photo'
      ? [...photoView(item.payload), ...recipeView(item.payload, byId, language)]
      : [...recipeView(item.payload, byId, language), ...photoView(item.payload)];

  return [
    head(item, part, kitchens),
    item.note ? el('p', { className: 'card' }, `Qeydin: ${item.note}`) : null,
    problem ? el('p', { className: 'card warnbox' }, problem) : null,
    change,
    later,
    languageTabs(reload),
    ...views,
    bar,
  ].filter(Boolean);
}
