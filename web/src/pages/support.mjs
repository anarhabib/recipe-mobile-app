import { said } from '../html.mjs';
import { page } from '../layout.mjs';
import { mailButton, questions } from '../parts.mjs';
import { texts } from '../texts.mjs';

import { sidePage } from './side.mjs';

const answered = ['wrong', 'missing', 'report', 'cancel'];

export function supportPage(site) {
  const items = answered.map((name) => [texts[`${name}Question`], texts[`${name}Answer`]]);

  return page({
    site,
    path: '/support',
    title: `${texts.support.az} · Nush`,
    description: texts.supportText.az,
    body: sidePage({
      light: texts.supportLight,
      bold: texts.supportBold,
      lead: texts.supportText,
      aside: mailButton(site, texts.writeEmail),
      content: `<h2>${said(texts.supportQuestions)}</h2>
${questions(items)}
<p class="lead"><a href="/delete-account">${said(texts.howDeleteQuestion)}</a></p>`,
    }),
  });
}
