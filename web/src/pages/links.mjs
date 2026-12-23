import { said } from '../html.mjs';
import { openButton, page, twoLineTitle } from '../layout.mjs';
import { texts } from '../texts.mjs';

const badLink = `<p class="lead" data-bad-link hidden>${said(texts.badLink)}</p>`;

/**
 * The page behind `/i/<name>`. It shows only the name that is in the address
 * and asks no server about it, so nobody can look people up here.
 */
export function invitePage(site) {
  return page({
    site,
    path: '/invite',
    title: 'Dostun səni Nush-a çağırır',
    description: texts.tagline.az,
    isPrivate: true,
    scripts: ['link_page.js', 'open_app.js'],
    body: `<section class="hero rise" data-link="i" data-form="^[a-z][a-z0-9_]{2,19}$">
${twoLineTitle(texts.inviteLight, texts.inviteBold)}
${badLink}
<div data-good-link>
<p class="code glass">@<span data-value></span></p>
<p class="lead">${said(texts.inviteText)}</p>
${openButton(site)}
<p class="small">${said(texts.inviteAgain)}</p>
</div>
</section>`,
  });
}

/**
 * The page behind `/f/<code>`, an invitation to a family. Only the app may
 * ask which family it is.
 */
export function familyPage(site) {
  return page({
    site,
    path: '/family',
    title: 'Səni Nush-da ailəyə çağırırlar',
    description: texts.tagline.az,
    isPrivate: true,
    scripts: ['link_page.js', 'open_app.js'],
    body: `<section class="hero rise" data-link="f" data-form="^[a-z0-9]{6,40}$">
${twoLineTitle(texts.familyLight, texts.familyBold)}
${badLink}
<div data-good-link>
<p class="lead">${said(texts.familyText)}</p>
<p class="code glass" data-value></p>
<button type="button" class="button light" data-copy><span data-before>${said(texts.copyCode)}</span><span data-after hidden>${said(texts.copied)}</span></button>
${openButton(site)}
<p class="small">${said(texts.inviteAgain)}</p>
</div>
</section>`,
  });
}

/** Cloudflare Pages shows `404.html` for every unknown address. */
export function notFoundPage(site) {
  return page({
    site,
    path: '/404',
    title: 'Nush',
    description: texts.tagline.az,
    isPrivate: true,
    body: `<section class="hero rise">
${twoLineTitle(texts.notFoundLight, texts.notFoundBold)}
<a class="button light" href="/">${said(texts.toHome)}</a>
</section>`,
  });
}
