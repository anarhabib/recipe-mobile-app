// While the page is still loading, "nush..." stands over it. The page stays
// visible, blurred, behind it.
(() => {
  if (document.readyState === 'complete') return;

  const words = { az: 'Yüklənir', ru: 'Загрузка', en: 'Loading' };
  const loader = document.createElement('div');
  loader.className = 'loader';
  loader.setAttribute('role', 'status');
  loader.setAttribute('aria-label', words[document.documentElement.lang] ?? words.az);
  loader.innerHTML = '<p>nush<span>.<span>.</span><span>.</span></span></p>';
  document.body.append(loader);

  addEventListener('load', () => {
    loader.classList.add('done');
    setTimeout(() => loader.remove(), 300);
  });
})();
