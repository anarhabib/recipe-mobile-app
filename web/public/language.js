// Shows the page in the visitor's language. It runs before the page is drawn,
// and the language isn't saved: a picked language goes along in the links (?l=ru).
(() => {
  const known = ['az', 'ru', 'en'];
  const root = document.documentElement;
  const picked = new URLSearchParams(location.search).get('l');
  const wanted = [picked, ...navigator.languages.map((it) => it.slice(0, 2))];

  function show(code) {
    root.dataset.lang = code;
    root.lang = code;
    for (const button of document.querySelectorAll('[data-pick]')) {
      button.setAttribute('aria-pressed', String(button.dataset.pick === code));
    }
  }

  function carry(code) {
    for (const link of document.querySelectorAll('a[href^="/"]')) {
      link.search = `?l=${code}`;
    }
  }

  show(wanted.find((code) => known.includes(code)) ?? 'az');

  document.addEventListener('DOMContentLoaded', () => {
    show(root.dataset.lang);
    if (known.includes(picked)) carry(picked);

    for (const button of document.querySelectorAll('[data-pick]')) {
      button.addEventListener('click', () => {
        const code = button.dataset.pick;
        show(code);
        carry(code);
        button.closest('details')?.removeAttribute('open');
        const address = new URL(location.href);
        address.searchParams.set('l', code);
        history.replaceState(null, '', address);
      });
    }
  });
})();
