import { call } from './api.js';
import { button, day, el, empty, heading, tag } from './dom.js';

const kinds = {
  liked: 'Bəyəndim',
  wrong_amount: 'Miqdar səhvdir',
  unclear_step: 'Addım aydın deyil',
  text_mistake: 'Mətndə səhv',
  wrong_photo: 'Şəkil səhvdir',
  other: 'Başqa',
};

let list = 'feedback';

function row(item, title, text, reload) {
  const read = () =>
    reload(() => call('admin_mark_read', { p_list: list, p_id: item.id }));

  return el(
    'div',
    { className: item.is_handled ? 'row message read' : 'row message' },
    el('strong', {}, title),
    el('span', {}, text),
    el('small', {}, `${item.language_code.toUpperCase()} · ${day(item.created_at)}`),
    item.is_handled ? tag('Oxunub') : button('Oxundu', read),
  );
}

function feedbackRow(item, reload) {
  const kind = kinds[item.kind] ?? item.kind;
  const text = item.note ? `${kind}: “${item.note}”` : kind;

  return row(item, item.title ?? item.recipe_id, text, reload);
}

function requestRow(item, reload) {
  return row(item, item.name, 'Siyahıda yoxdur', reload);
}

export async function inboxPage(reload) {
  const isFeedback = list === 'feedback';
  const items = await call(isFeedback ? 'admin_feedback' : 'admin_requests');
  const toRow = isFeedback ? feedbackRow : requestRow;
  const show = (name) => () => {
    list = name;
    reload();
  };

  return [
    heading(
      'Rəylər və istəklər',
      'Tətbiqdən göndərilənlər. Kimin göndərdiyi saxlanmır.',
    ),
    el(
      'div',
      { className: 'actions start' },
      button('Rəylər', show('feedback'), isFeedback),
      button('Ərzaq istəkləri', show('requests'), !isFeedback),
    ),
    items.length
      ? el('div', { className: 'card' }, ...items.map((item) => toRow(item, reload)))
      : empty('Hələ heç nə göndərilməyib.'),
  ];
}
