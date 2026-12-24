# What counts as a healthy dish

"Only healthy dishes" (Profile and the first start) uses `HealthyCheck` (`lib/features/recipes/domain/services/healthy_check.dart`). This file says where the rule comes from. Change a number only together with its source.

Healthy doesn't mean low in calories. Calories aren't part of the rule, because none of the sources below counts them.

## The rule

One serving (without tap water) must have all of this:

| What | Good | Still healthy, with a note |
|---|---|---|
| Vegetables and fruit | at least 0.9 of a portion (a portion is 80 g fresh, 30 g dried) | |
| Good food altogether | at least 2 portions | |
| Kinds of good food | at least 2 of: vegetables, fruit, whole grain, dairy, protein. Half a portion counts. A dish that is at least 90% vegetables and fruit needs only one | |
| Saturated fat | at most 4 g. The fat of fish, nuts, seeds and soy isn't counted | up to 11 g |
| Added sugar | at most 10 g. The sugar of fruit and milk isn't counted | up to 25 g |
| Salt | at most 1.725 g (690 mg of sodium) | up to 5 g |
| Processed meat | none | |

**The second column is Anar's choice (2026-12-20), not a source's.** A dish with enough vegetables and protein isn't left out only for its salt, fat or sugar; the note tells the user and advises using less. 5 g of salt is all that the WHO advises for a whole day. 11 g of saturated fat and 25 g of sugar are half of the WHO's most for a day (10% of 2,000 kcal each). No source calls such a serving healthy, so the note must stay. Recipes are never changed to pass: they follow their source.

**The note** (`HealthNote`) stands under the nutrition card on Recipe detail while "Only healthy dishes" is on: "Duzu çoxdur: porsiyada 2,5 q". It comes for every dish above the first column. A healthy dish also gets advice: "Daha sağlam olması üçün azalda bilərsən: Soya sousu". It names only what a cook can use less of (oil, butter, sauce, cheese, sugar) and only when that brings at least a quarter of the total; never the eggs, the lean meat or the main part of the dish.

**The joke** (`HealthyCheck.problemOf`, `docs/NUTRITION_GOALS.md`) names the main reason why a dish isn't healthy: processed meat, then salt, saturated fat, added sugar, and last too few vegetables.

The portions are in `FoodGroup`. An ingredient without the facts makes the dish not healthy.

## Adding a recipe

Whether a dish is healthy is never typed in: the app works it out, and the note too. For every new recipe:

1. Follow the recipe's source. Never lower the salt, fat or sugar so that it passes.
2. Give each new ingredient `saturates`, `sugars`, `salt` (USDA, per 100 g) and the right `food_group`. One missing value makes every dish with it not healthy.
3. Choose `food_group` with care, because it also decides the advice. `other`, `cheese` and `added-sugar` are what a cook can use less of. Lean meat, eggs, fish, pulses and vegetables never are. Sausage and ham are `processed-meat`, and such a dish is never healthy.
4. If the source lists salt, list it as an ingredient too, so that it is counted.
5. Run `flutter test test/assets/seed/healthy_recipes_test.dart`. If the dish passes, the test fails and names it: add it to the right list (with or without a note) and correct the numbers under "Now".
6. If the result looks wrong, check the amounts and the `food_group` first. If the rule itself seems wrong, ask Anar; don't change a limit for one dish.
7. Allergens: give each new ingredient `allergens` and `may_contain` (`assets/seed/README.md`). When unsure, put it in `may_contain` and ask Anar.
8. “Cook without” (Anar, 2026-12-24): if an ingredient is only sprinkled on, served beside or added at the end, propose it for `optionalIngredients`, and add it only after Anar approves. Never one that is cooked into the dish.

## Sources

- **FDA, "healthy" on food labels, December 2024** ([page](https://www.fda.gov/food/nutrition-food-labeling-and-critical-foods/use-healthy-claim-food-labeling), 21 CFR 101.65(d)): the limits for a meal, the portions, and that the fat of fish, nuts, seeds and soy isn't counted.
- **WHO, healthy diet** ([fact sheet](https://www.who.int/news-room/fact-sheets/detail/healthy-diet)): 400 g of vegetables and fruit a day, which is five portions of 80 g. Potatoes don't count. Under 5 g of salt a day.
- **FAO and WHO, What are healthy diets?, 2024** ([statement](https://www.who.int/publications/i/item/9789240101876)): enough, balanced, moderate and varied food, with little processing.
- **IARC, part of WHO** ([questions and answers](https://www.who.int/news-room/questions-and-answers/item/cancer-carcinogenicity-of-the-consumption-of-red-meat-and-processed-meat)): processed meat causes cancer (Group 1), red meat probably does (Group 2A).
- **Global Burden of Disease 2017, Lancet** ([study](https://pmc.ncbi.nlm.nih.gov/articles/PMC6899507/)): too much salt, too little whole grain and too little fruit cost the most lives.

## What is our own choice

So the app must never say that the FDA or WHO approved a dish.

- The FDA asks a meal for three kinds of food and three portions. With that only about 5 of our first 50 recipes passed, so we ask for two.
- The FDA names only game meat, because other meat isn't its job. We count lean chicken, beef and lamb the same way. Fatty meat doesn't count as good food.
- The limits are the ones for a whole meal, also for a small dish.
- 80 g for a portion of vegetables is the WHO's; the FDA measures half a cup.
- Dry lentils and raw fish have their own portion, worked back from the cooked one.
- The portion of whole grain is for dry grain. Cooked buckwheat, oats and the like are `other`, or the water in them would count as grain.
- Fruit juice, honey, syrup and sweetened food (jam, chocolate, ketchup, fruit yogurt) are `added-sugar`. The WHO counts the sugar of juice, honey and syrup as free sugar too. Of sweetened food all the sugar counts, also the part from its milk or fruit.
- Potatoes and sweet potatoes are `other`, as the WHO doesn't count them as vegetables.

## What it can't know

- **Salt that the cook adds.** 48 of the first 50 recipes don't list it; the newer ones do when their source does, so a dish can be saltier than we count.
- Trans fat, and how much an ingredient was processed.

## Now

69 of the 218 recipes pass, 48 of them with a note; `test/assets/seed/healthy_recipes_test.dart` lists them. The salt from soy sauce is counted but the cook's salt in other dishes isn't, so the two can't be compared exactly. Of the first 50, the other 16 have too few vegetables or too little good food, except spinach chighirtma (13 g of saturated fat, from butter). Of the 31 fast food recipes 14 pass, 12 of them with a note. Of the 25 national dishes from azerbaijan.az 4 pass, all with a note, and none of the sweets does. The rest fail as fast food usually does: too few vegetables, and in the cheeseburger, the pide, the kumpir and the meat qutab also too much saturated fat. The hot dog is processed meat. Of the 12 dishes of the next batch (2026-12-23) only the Caesar salad passes, with a note. Of the 8 of the batch after it only the ribollita passes, with a note. Of the 11 of the third batch only the pico de gallo passes. Of the 20 of the fourth batch 3 pass: the caponata, the green chilaquiles and the chicken pozole. Of the 6 of the fifth batch only the pasta e fagioli passes, with a note. Of the 25 of the sixth batch 3 pass: the meatloaf, and with a note the eggplant parmigiana and the Japanese chicken curry. Of the 30 of the seventh batch 7 pass: the Waldorf salad and the hush puppies, and with a note the pumpkin risotto, the eggplant rollatini, the gnocchi alla sorrentina, the mushroom polenta and the green enchiladas.
