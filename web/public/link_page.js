// Fills an invitation page from its own address: /i/<name> or /f/<code>.
(() => {
  const section = document.querySelector('[data-link]');
  const { link, form } = section.dataset;
  const [, folder, value = ''] = location.pathname.toLowerCase().split('/');

  if (folder !== link || !new RegExp(form).test(value)) {
    section.querySelector('[data-good-link]').hidden = true;
    section.querySelector('[data-bad-link]').hidden = false;
    return;
  }

  section.querySelector('[data-value]').textContent = value;
  section.querySelector('[data-open]').href = `nush://${link}/${value}`;

  const copy = section.querySelector('[data-copy]');
  copy?.addEventListener('click', async () => {
    await navigator.clipboard.writeText(value);
    copy.querySelector('[data-before]').hidden = true;
    copy.querySelector('[data-after]').hidden = false;
  });
})();
