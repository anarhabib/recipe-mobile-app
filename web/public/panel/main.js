import { call } from './api.js';
import { finishSignIn, isSignedIn, signIn, signOut } from './auth.js';
import { button, el, empty } from './dom.js';
import { flagsPage } from './flags.js';
import { homePage } from './home.js';
import { inboxPage } from './inbox.js';
import { queuePage } from './queue.js';
import { reportsPage } from './reports.js';
import { usersPage } from './users.js';

const pages = {
  queue: ['Təsdiq növbəsi', queuePage],
  home: ['Ana ekran', homePage],
  users: ['İstifadəçilər', usersPage],
  reports: ['Şikayətlər', reportsPage],
  inbox: ['Rəylər və istəklər', inboxPage],
  flags: ['Funksiya açarları', flagsPage],
};

const app = document.querySelector('#app');
const content = el('main');
let asked = 0;

function showSignIn(message) {
  const [text, label, action] = message
    ? [message, 'Başqa hesabla daxil ol', signOut]
    : ['Yalnız admin hesabı daxil ola bilər.', 'Google ilə daxil ol', signIn];

  app.replaceChildren(
    el(
      'div',
      { className: 'card sign-in' },
      el('strong', { className: 'logo' }, 'Nush'),
      el('h1', {}, 'Admin panel'),
      el('p', {}, text),
      button(label, action, true),
    ),
  );
}

function currentPage() {
  const name = location.hash.slice(1);

  return Object.hasOwn(pages, name) ? name : 'home';
}

/** Draws the page again, after doing `change` if there is one. */
async function reload(change) {
  const turn = ++asked;
  const name = currentPage();
  for (const link of app.querySelectorAll('nav a')) {
    link.ariaCurrent = link.hash === `#${name}` ? 'page' : null;
  }

  try {
    await change?.();
    const nodes = await pages[name][1](reload);
    if (turn === asked) content.replaceChildren(...nodes);
  } catch (error) {
    console.error(error);
    content.replaceChildren(
      empty('Alınmadı. İnterneti yoxla və səhifəni yenilə.'),
    );
  }
}

function showPanel() {
  const links = Object.entries(pages).map(([name, [label]]) =>
    el('a', { href: `#${name}` }, label),
  );
  const menu = el(
    'nav',
    {},
    el('strong', { className: 'logo' }, 'Nush'),
    ...links,
    button('Çıxış', signOut),
  );

  app.replaceChildren(el('div', { className: 'panel' }, menu, content));
  window.addEventListener('hashchange', () => reload());
  reload();
}

async function start() {
  await finishSignIn();
  if (!isSignedIn()) return showSignIn();
  if (!(await call('is_admin'))) {
    return showSignIn('Bu hesab admin deyil.');
  }

  showPanel();
}

start().catch((error) => {
  console.error(error);
  showSignIn('Giriş alınmadı. Yenidən cəhd et.');
});
