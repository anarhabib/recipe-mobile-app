/// The choices in Discover's category row, in the order they are shown.
///
/// [pantry] shows what can be cooked with the ingredients at home.
/// [friends] shows what the people the user follows share. It is not one of
/// the app's own recipes, so nothing filters it.
/// [goals] shows what fits what is left of today's goals.
/// [fit] is not stored on recipes: it is worked out from their nutrition.
/// [kitchens] shows a second row, where a world kitchen is picked.
enum MealCategory {
  pantry,
  friends,
  goals,
  bowl,
  fit,
  breakfast,
  hearty,
  fastFood,
  sweets,
  kitchens,
}
