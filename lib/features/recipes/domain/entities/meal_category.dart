/// The choices in Discover's category row, in the order they are shown.
///
/// [pantry] shows what can be cooked with the ingredients at home.
/// [goals] shows what fits what is left of today's goals.
/// [fit] is not stored on recipes: it is worked out from their nutrition.
/// [kitchens] shows a second row, where a world kitchen is picked.
enum MealCategory {
  pantry,
  goals,
  bowl,
  fit,
  breakfast,
  hearty,
  fastFood,
  sweets,
  kitchens,
}
