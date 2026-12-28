// Building the page. Text from users is only ever set as text, never as HTML.

export function el(tag, props = {}, ...children) {
  const node = document.createElement(tag);
  for (const [name, value] of Object.entries(props)) {
    if (name.startsWith('on')) {
      node.addEventListener(name.slice(2), value);
    } else if (name in node) {
      node[name] = value;
    } else {
      node.setAttribute(name, value);
    }
  }
  node.append(...children.filter((child) => child !== null));

  return node;
}

export function heading(title, subtitle) {
  return el(
    'div',
    { className: 'heading' },
    el('h1', {}, title),
    el('p', {}, subtitle),
  );
}

export function button(label, onClick, isPrimary = false) {
  const className = isPrimary ? 'button primary' : 'button';

  return el('button', { type: 'button', className, onclick: onClick }, label);
}

export function tag(label, isWarm = false) {
  return el('span', { className: isWarm ? 'tag warm' : 'tag' }, label);
}

export function empty(text) {
  return el('p', { className: 'card empty' }, text);
}

export function day(timestamp) {
  return new Date(timestamp).toLocaleDateString('az-AZ', {
    timeZone: 'Asia/Baku',
  });
}

/** Asks "are you sure?" in a box of our own and answers true or false. */
export function confirmed(question, action) {
  return new Promise((resolve) => {
    const box = el('dialog', { className: 'card' });
    const answer = (value) => () => box.close(value);
    box.append(
      el('p', {}, question),
      el(
        'div',
        { className: 'actions' },
        button('Ləğv et', answer('no')),
        button(action, answer('yes'), true),
      ),
    );
    box.addEventListener('close', () => {
      box.remove();
      resolve(box.returnValue === 'yes');
    });
    document.body.append(box);
    box.showModal();
  });
}

/** Asks for a few words; answers null when the box is closed. */
export function asked(question, action) {
  return new Promise((resolve) => {
    const box = el('dialog', { className: 'card' });
    const text = el('textarea', { rows: 4, maxLength: 1000 });
    box.append(
      el('label', {}, question, text),
      el(
        'div',
        { className: 'actions' },
        button('Ləğv et', () => box.close('no')),
        button(action, () => box.close('yes'), true),
      ),
    );
    box.addEventListener('close', () => {
      box.remove();
      resolve(box.returnValue === 'yes' ? text.value.trim() : null);
    });
    document.body.append(box);
    box.showModal();
  });
}
