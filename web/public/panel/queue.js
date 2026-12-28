// New recipes wait here; nothing reaches the app without the admin's yes.
import { call } from './api.js';
import { button, el, empty, heading, tag } from './dom.js';
import { detail } from './queue_detail.js';
import { publishBar } from './queue_publish.js';
import { upload } from './queue_upload.js';

const lists = {
  waiting: 'Gözləyən',
  redo: 'Düzəlişdə',
  rejected: 'Rədd edilən',
  approved: 'Təsdiqlənən',
  published: 'Dərc edilən',
};

let list = 'waiting';
let selected = null;
let isEditing = false;

function statusOf(item) {
  if (list !== 'waiting') return lists[list];

  return item.recipe_status === 'approved' ? 'Şəkil gözləyir' : 'Resept gözləyir';
}

function entry(item, reload) {
  const open = () => {
    selected = item.id;
    isEditing = false;
    reload();
  };
  const doubts = item.doubts ? ` · ${item.doubts} şübhə` : '';
  const image = item.photo?.startsWith('https://')
    ? el('img', { src: item.photo, alt: '', loading: 'lazy' })
    : null;

  return el(
    'button',
    {
      type: 'button',
      className: item.id === selected ? 'card item sel' : 'card item',
      onclick: open,
    },
    image,
    el(
      'span',
      {},
      el('b', {}, item.title ?? item.id),
      tag(statusOf(item) + doubts, item.doubts > 0),
    ),
  );
}

function filters(reload) {
  const buttons = Object.entries(lists).map(([name, label]) =>
    button(label, () => {
      list = name;
      selected = null;
      isEditing = false;
      reload();
    }, name === list),
  );

  return el('div', { className: 'actions start' }, ...buttons);
}

export async function queuePage(reload) {
  const items = await call('admin_queue', { p_list: list });
  if (!items.some((item) => item.id === selected)) {
    selected = items[0]?.id ?? null;
    isEditing = false;
  }
  const top = [
    heading('Təsdiq növbəsi', 'Sən təsdiqləməyən resept tətbiqdə görünmür.'),
    upload(reload),
    filters(reload),
    publishBar(list === 'approved' ? items : [], reload),
  ].filter(Boolean);
  if (!selected) return [...top, empty('Bu siyahıda resept yoxdur.')];

  const open = await detail(selected, {
    reload,
    isEditing,
    setEditing: (value) => (isEditing = value),
    isPublished: list === 'published',
  });

  return [
    ...top,
    el(
      'div',
      { className: 'queue' },
      el('div', { className: 'list' }, ...items.map((item) => entry(item, reload))),
      el('div', { className: 'detail' }, ...open),
    ),
  ];
}
