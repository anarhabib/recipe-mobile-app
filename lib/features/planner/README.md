# planner

The weekly meal plan, shown inside the Diary tab, and the automatic week menu
of Nush Plus.

- `MealPlanStore`: the planned meals, saved on the phone.
- `PlanShopping`: what the plan needs from the shop.
- `WeekMenuBuilder`: makes a week's menu for the user's goals, without AI.
  `MenuTasks` says which dishes are needed, `MenuPool` which are allowed and
  `MenuCost` how good a choice is.
