/** The words of `amount…` in `l10n/app_*.arb`, by the ingredient's unit. */
const units = {
  az: { g: 'q', piece: 'ədəd', sheet: 'vərəq', tbsp: 'xörək qaşığı', clove: 'diş' },
  ru: {
    g: 'г',
    piece: 'шт.',
    sheet: { one: 'лист', few: 'листа', many: 'листов', other: 'листа' },
    tbsp: 'ст. л.',
    clove: { one: 'зубчик', few: 'зубчика', many: 'зубчиков', other: 'зубчика' },
  },
  en: {
    g: 'g',
    piece: { one: 'pc', other: 'pcs' },
    sheet: { one: 'sheet', other: 'sheets' },
    tbsp: 'tbsp',
    clove: { one: 'clove', other: 'cloves' },
  },
};

/** An amount with its unit, such as `400 q` or `4,5 листа`. */
export function amountText(amount, unit, language) {
  const word = units[language][unit];
  if (!word) throw new Error(`No word for the unit ${unit} in ${language}`);

  const number = new Intl.NumberFormat(language, {
    maximumFractionDigits: 2,
  }).format(amount);
  if (typeof word === 'string') return `${number} ${word}`;

  return `${number} ${word[new Intl.PluralRules(language).select(amount)]}`;
}
