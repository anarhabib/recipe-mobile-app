import { said } from '../html.mjs';
import { twoLineTitle } from '../layout.mjs';

/** Two columns: the title stays on the left, the page's content on the right. */
export function sidePage({ light, bold, lead, aside = '', content }) {
  return `<div class="side rise">
<div class="side-head">
${twoLineTitle(light, bold)}
<p class="lead">${said(lead)}</p>
${aside}
</div>
<div class="side-content">${content}</div>
</div>`;
}
