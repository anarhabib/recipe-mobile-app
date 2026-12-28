// One waiting recipe: first the recipe, then its photo.
import { call } from './api.js';
import { button, el } from './dom.js';
import { decisions } from './queue_actions.js';
import { editView } from './queue_edit.js';
import * as food from './queue_food.js';
import { photoView, recipeView } from './queue_view.js';

let language = 'az';

function stepOf(item) {
  return item.recipe_status === 'approved' ? 'photo' : 'recipe';
}

function head(item, part) {
  const { recipe } = item.payload;
  const stepper = el(
    'div',
    { className: 'stepper' },
    el('span', { className: part === 'recipe' ? 'on' : 'done' }, '1 Resept'),
    el('span', { className: part === 'photo' ? 'on' : '' }, '2 Şəkil'),
  );
  const facts = [
    recipe.title?.en,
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

function editor(item, byId, reload, close) {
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
    editView(draft, byId),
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

export async function detail(id, { reload, isEditing, setEditing }) {
  const item = await call('admin_queue_item', { p_id: id });
  if (!item) return [];
  const byId = await food.foodOf(item.payload);
  const part = stepOf(item);
  const edit = (value) => () => {
    setEditing(value);
    reload();
  };
  if (isEditing) {
    return [head(item, part), ...editor(item, byId, reload, edit(false))];
  }

  const problem = food.problems[item[`${part}_problem`]];
  const views =
    part === 'photo'
      ? [...photoView(item.payload), ...recipeView(item.payload, byId, language)]
      : [...recipeView(item.payload, byId, language), ...photoView(item.payload)];

  return [
    head(item, part),
    item.note ? el('p', { className: 'card' }, `Qeydin: ${item.note}`) : null,
    problem ? el('p', { className: 'card warnbox' }, problem) : null,
    el('div', { className: 'actions start' }, button('Redaktə et', edit(true))),
    languageTabs(reload),
    ...views,
    el('div', { className: 'actions bar' }, ...decisions(item, part, reload)),
  ].filter(Boolean);
}
