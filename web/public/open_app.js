// When the page is still in front a moment after "Open in the app", the app
// isn't on this device, and the page says so.
(() => {
  const button = document.querySelector('[data-open]');
  const noApp = document.querySelector('[data-no-app]');

  button.addEventListener('click', () => {
    setTimeout(() => {
      if (!document.hidden && document.hasFocus()) noApp.hidden = false;
    }, 1500);
  });
})();
