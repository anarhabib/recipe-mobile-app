# food_ai

AI features (Phase 10, `docs/DESIGN.md` §10): calories from a photo of a
plate, My pantry from a photo of the fridge, and a meal idea from what is at
home. Design: `design/screens/AiPhoto.dc.html`.

- `domain/`: what the AI may answer with (names, ingredient ids and grams,
  never calories) and how grams become the lines of an own meal.
- `data/`: the camera and `FoodAiRepository`, which calls the Edge Function
  `supabase/functions/food-ai`. The app never talks to the AI itself.
- `presentation/`: the three pages. `AiPhotoPage` is what the two photo pages
  share.

Each feature has its own switch in `feature_flags`.
