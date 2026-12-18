# Seed data check (December 2026)

`assets/seed/recipes.json` was checked against traditional recipes and USDA nutrition data. Most of it is right. These are the fixes to make in a later task. Don't change the seed and its tests in the middle of another task.

## Ingredient nutrition (per 100 g)
- About 38 of 42 values match USDA SR Legacy.
- Black beans use the boiled values: rename the ingredient to "cooked black beans".
- Chestnuts use the roasted values: rename to "roasted chestnuts".
- Grape leaves match the canned (brined) values: fine, say "brined".
- Gnocchi is about 11% low: use about 169 kcal per 100 g.
- Mint uses peppermint values: fine.
- Avocado: one Hass avocado is about 136 g, not 150 g.
- Thin lavash could not be checked against USDA: use a bakery label value.

## Recipes
- **Şah plov:** 6 servings, not 4. Ghee about 150 g, 6 to 8 lavash sheets, add an onion, total time about 120 min. That gives about 930 kcal per serving.
- **Göy qutabı:** add flour dough salt, water and onion; butter for brushing; about 70 min.
- **Yarpaq dolması:** add dill, about 70 g of each herb, about 40 g butter; about 150 min.
- **Göy kükü:** remove the walnuts; butter about 60 g.
- **Lülə kabab:** add about 50 g tail fat, 3 onions, sumac and herbs, and a chill step.
- **Pesto ilə nyokki:** 30 g Parmesan plus 15 g Pecorino, 40 g oil, 400 g gnocchi; about 660 to 690 kcal per serving.
- **Qızılbalıqlı poke:** it is Hawaiian, not Japanese. Add sesame oil and spring onion; about 35 min.
- **Qara lobyalı kasa:** add spices, use long-grain rice and cooked beans; label it Tex-Mex.
- **Mərci şorbası:** 100 g lentils, about 1 L water, add potato, dried mint, pul biber and lemon; about 330 kcal per serving, 40 min.
- **Menemen:** add salt and pul biber, onion optional, 25 min.
