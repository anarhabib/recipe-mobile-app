/// The dishes that are still themselves without one ingredient: recipe id to
/// ingredient id. Each pair was read in the steps and approved by Anar
/// (2026-12-24, later ones too). Never add one by guessing: a lavash under a plov is the
/// dish, a lavash next to a kebab is not.
const optionalIngredients = <String, String>{
  'chicken-burrito-bowl': 'sour-cream',
  'chickpea-bowl': 'feta',
  'chicken-shish': 'thin-lavash',
  'lula-kebab': 'thin-lavash',
  'qutab-greens': 'butter',
  'minestrone': 'parmesan',
  'beef-tacos': 'cheddar',
  'bean-burrito': 'cheddar',
  'ezme': 'walnuts',
  'tekkadon': 'sesame-seeds',
  'chicken-okonomiyaki': 'sesame-seeds',
  'nasu-dengaku': 'sesame-seeds',
  'sunomono-cucumber-wakame': 'sesame-seeds',
  'olivier-salad': 'dill',
};
