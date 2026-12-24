import { call } from './api.js';
import { button, day, el, empty, heading, tag } from './dom.js';

const filters = {
  all: ['Hamısı', () => true],
  plus: ['Plus', (user) => user.is_plus],
  free: ['Pulsuz', (user) => !user.is_plus],
};

let filter = 'all';

function plan(user) {
  if (!user.is_plus) return tag('Pulsuz');

  const until = user.plan_until ? ` · ${day(user.plan_until)}-dək` : '';

  return tag(`Plus${until}`, true);
}

function cell(label, content) {
  return el('span', { 'data-label': label }, content);
}

function row(user) {
  return el(
    'div',
    { className: 'row user' },
    el(
      'div',
      { className: 'who' },
      el('strong', {}, user.handle ? `@${user.handle}` : 'Ad seçməyib'),
      el('small', {}, user.email ?? 'E-poçt yoxdur'),
    ),
    cell('Plan', plan(user)),
    cell('AI bu gün', String(user.ai_today)),
    cell('AI 30 gündə', String(user.ai_month)),
    cell('Qeydiyyat', day(user.created_at)),
  );
}

export async function usersPage(reload) {
  const users = await call('admin_users');
  const shown = users.filter(filters[filter][1]);
  const buttons = Object.entries(filters).map(([name, [label]]) =>
    button(
      label,
      () => {
        filter = name;
        reload();
      },
      name === filter,
    ),
  );

  return [
    heading(
      'İstifadəçilər',
      'Hesab məlumatı və saylar. Sorğuların məzmunu, gündəlik və reseptlər görünmür.',
    ),
    el('div', { className: 'actions start' }, ...buttons),
    shown.length
      ? el('div', { className: 'card' }, ...shown.map(row))
      : empty('Belə istifadəçi yoxdur.'),
  ];
}
