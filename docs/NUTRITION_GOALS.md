# How the daily goals are worked out

`GoalCalculator` (`lib/features/nutrition/domain/services/goal_calculator.dart`) turns the user's sex, age, height, weight, activity and aim into goals for a day. This file says where each number comes from. Change a number only together with its source.

The result is an estimate for healthy adults, not medical advice. The page says so, and tells people who are pregnant, breastfeeding or ill to ask a doctor.

## Steps

1. **Resting calories (Mifflin-St Jeor, 1990):** `10 × kg + 6.25 × cm − 5 × years`, then `+ 5` for men or `− 161` for women.
   - Made from measurements of 498 healthy adults aged 19 to 78 ([study](https://pubmed.ncbi.nlm.nih.gov/2305711/)).
   - A review of four common formulas found it the most reliable: within 10% of the measured value for more people than the others. For one person it can still be further off ([Frankenfield, 2005](https://pure.psu.edu/en/publications/comparison-of-predictive-equations-for-resting-metabolic-rate-in-/)).
   - So the app accepts ages 18 to 80 only.
2. **Activity:** resting calories × 1.4 (no sport), 1.5 (1–2 times a week), 1.6 (3–4 times), 1.75 (5–7 times) or 2.0 (hard physical work, or training twice a day). The ranges are from [FAO/WHO/UNU, 2004](https://www.fao.org/4/y5686e/y5686e07.htm): 1.40–1.69 light, 1.70–1.99 active, 2.00–2.40 vigorous; one hour of sport a day is 1.75 there. The steps between are our own even ones. The result keeps the weight as it is.
3. **Aim:**
   - **Lose:** 500 kcal less, but not under 1 200 (women) or 1 500 (men). Both are from the [2013 AHA/ACC/TOS guideline](https://pmc.ncbi.nlm.nih.gov/articles/PMC5819889). It never goes above what keeps the weight.
   - **Keep:** no change.
   - **Gain:** 300 kcal more. **This number is our own careful choice, not a proven one:** a [2019 review](https://pmc.ncbi.nlm.nih.gov/articles/PMC6710320) says the best surplus isn't known.
   - Someone underweight (body mass index under 18.5) who picks *lose* gets the goals for *keep*, and the page says why.
4. **Protein:** 0.8 g per kg to keep the weight (the recommended intake in the US and Canada), 1.6 g per kg to lose or gain. More than about 1.6 g brought no more muscle in people who train ([Morton, 2018](https://pubmed.ncbi.nlm.nih.gov/28698222/)); using it for losing weight too is our choice. Weight above a body mass index of 25 isn't counted, and protein stays between 10% and 25% of the calories.
5. **Fat:** 30% of the calories. **Carbs:** the rest. Both stay inside the recommended ranges for adults: protein 10–35%, fat 20–35%, carbs 45–65%.
6. **Fiber:** 14 g per 1 000 kcal ([Institute of Medicine](https://nap.nationalacademies.org/read/11537/chapter/7)).

Goals are rounded to 50 kcal, 5 g, and 1 g for fiber, because the formula isn't more exact than that.

## When the goal is reached

`GoalDay` compares a day's calories with the goal. Both limits are our own choice, because the goal is only an estimate:

- **Reached:** from 90% to 110% of the goal. **Missed:** more than that at any time, or less once the day is over. An empty day isn't judged, and nobody is without own goals.
- **Notifications** (`GoalNotices`, a switch on the goals page): at once when a meal goes over the goal, and at 20:30 when less than 90% was eaten.
- **Playful notes** (`FoodJokeNotices`, `FoodJokeCard`, Anar's idea, 2026-12-22): with own goals, the day's first meal that isn't healthy (`HealthyCheck.problemOf`) gets a joke on the phone and, for the rest of today, on the Diary. At most one a day.
  - The texts are Anar's choice: one or two short sentences, as a friend would write, with one emoji. Not too jokey, never artificial, and never about the person's body or willpower.
  - An own meal counts only when it has processed meat or far too much salt, fat or sugar (`excessOf`): a boiled egg needs no vegetables. An unknown ingredient gives no joke.
  - Over the calorie goal the phone sends only the goal's notification. The Diary still has the joke.
  - There is no switch of its own (Anar, 2026-12-23). The phone sends it only while "Hədəf bildirişləri" is on; the Diary always shows it.
- **Weeks** (`GoalWeeks`): seven reached days in a row are one badge. A day counts when it is over.
- Old days are compared with today's goal, because old goals aren't saved. A badge stays anyway (`StoreKey.goalWeeks`, only on the phone).

## Without answers

The goals are the FDA's reference values for 2 000 kcal (`DailyValues`). When only the calories are changed by hand, the other goals follow them.

## Privacy

The body (`BodyProfileStore`) is health data. It stays on the phone: it isn't synced, sent or written to the log. Only the finished goals go to the account.
