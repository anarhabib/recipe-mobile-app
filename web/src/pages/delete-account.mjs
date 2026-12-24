import { said } from '../html.mjs';
import { page } from '../layout.mjs';
import { mailButton, textList } from '../parts.mjs';
import { texts } from '../texts.mjs';

import { sidePage } from './side.mjs';

const steps = [texts.stepProfile, texts.stepAccount, texts.stepDelete];
const removed = [texts.goesProfile, texts.goesLists, texts.goesRecipes];

export function deleteAccountPage(site) {
  const panel = (title, inner) =>
    `<section class="glass panel"><h2>${said(title)}</h2>${inner}</section>`;

  return page({
    site,
    path: '/delete-account',
    title: `${texts.deleteAccount.az} · Nush`,
    description: texts.deleteText.az,
    body: sidePage({
      light: texts.deleteLight,
      bold: texts.deleteBold,
      lead: texts.deleteText,
      content: [
        panel(texts.fromApp, `<ol class="steps">${steps.map((step) => `<li><p>${said(step)}</p></li>`).join('')}</ol>`),
        panel(
          texts.noAccessTitle,
          `<p>${said(texts.noAccessText)}</p>${mailButton(site, texts.writeDelete, 'Nush hesabını silmək')}`,
        ),
        panel(texts.whatGoes, `${textList(removed)}<p>${said(texts.goesNote)}</p>`),
      ].join(''),
    }),
  });
}
