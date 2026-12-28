// Inputs that write straight into the draft being edited.
import { el } from './dom.js';
import { languages } from './queue_food.js';

function change(target, key, isNumber) {
  return (event) => {
    const { value } = event.target;
    target[key] = isNumber ? Number(value) : value;
  };
}

export function field(label, target, key, { isNumber, isLong } = {}) {
  const input = el(isLong ? 'textarea' : 'input', {
    value: target[key] ?? '',
    oninput: change(target, key, isNumber),
  });
  if (isNumber) Object.assign(input, { type: 'number', step: 'any', min: 0 });
  if (isLong) input.rows = 3;

  return el('label', {}, label, input);
}

/** The same text in all three languages. */
export function localized(label, target, key, options) {
  target[key] ??= {};

  return languages.map((code) =>
    field(`${label} (${code.toUpperCase()})`, target[key], code, options),
  );
}

export function choice(label, target, key, options) {
  const select = el(
    'select',
    { onchange: change(target, key) },
    ...Object.entries(options).map(([value, text]) =>
      el('option', { value }, text),
    ),
  );
  select.value = target[key];

  return el('label', {}, label, select);
}

/** Ticks that keep a list of codes in `target[key]`. */
export function ticks(label, target, key, options) {
  const boxes = Object.entries(options).map(([code, text]) => {
    const box = el('input', {
      type: 'checkbox',
      checked: target[key]?.includes(code) ?? false,
      onchange: () => {
        const rest = (target[key] ?? []).filter((item) => item !== code);
        target[key] = box.checked ? [...rest, code] : rest;
      },
    });

    return el('label', { className: 'tick' }, box, text);
  });

  return el('fieldset', {}, el('legend', {}, label), ...boxes);
}
