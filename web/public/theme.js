// Light or dark. A button's choice is kept on this device; without one the
// site follows the device's setting. It runs before the page is drawn.
(() => {
  const root = document.documentElement;
  const device = matchMedia('(prefers-color-scheme: dark)');
  const colors = { light: '#F4F5F1', dark: '#12160D' };
  const key = 'theme';

  // Storage can be blocked, such as in some private windows.
  function saved() {
    try {
      return localStorage.getItem(key);
    } catch {
      return null;
    }
  }

  function save(theme) {
    try {
      localStorage.setItem(key, theme);
    } catch {
      // The choice then lasts only for this page.
    }
  }

  function show(theme) {
    root.dataset.theme = theme;
    document.querySelector('meta[name="theme-color"]')?.setAttribute('content', colors[theme]);
    document.querySelector('[data-theme-switch]')?.setAttribute('aria-pressed', String(theme === 'dark'));
  }

  const wanted = () => saved() ?? (device.matches ? 'dark' : 'light');

  show(wanted());
  device.addEventListener('change', () => show(wanted()));

  document.addEventListener('DOMContentLoaded', () => {
    show(root.dataset.theme);
    document.querySelector('[data-theme-switch]')?.addEventListener('click', () => {
      const theme = root.dataset.theme === 'dark' ? 'light' : 'dark';
      save(theme);
      show(theme);
    });
  });
})();
