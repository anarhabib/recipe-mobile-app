/** The site's languages. The first is shown when the browser has no other. */
export const languages = ['az', 'ru', 'en'];

export const languageNames = { az: 'AZ', ru: 'RU', en: 'EN' };

/** The value of `make` for every language, such as `{az, ru, en}`. */
export function inEach(make) {
  return Object.fromEntries(languages.map((code) => [code, make(code)]));
}
