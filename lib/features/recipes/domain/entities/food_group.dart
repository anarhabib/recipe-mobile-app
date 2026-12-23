import 'package:nush/features/recipes/domain/entities/food_family.dart';

/// What an ingredient counts as in a healthy meal. The portions are from the
/// FDA's "healthy" rule, see `docs/HEALTHY_FOOD.md`.
enum FoodGroup {
  vegetable('vegetable', FoodFamily.vegetables, portion: 80),
  fruit('fruit', FoodFamily.fruit, portion: 80),
  driedFruit('dried-fruit', FoodFamily.fruit, portion: 30),
  wholeGrain('whole-grain', FoodFamily.grains, portion: 21),
  dairy('dairy', FoodFamily.dairy, portion: 160),
  cheese('cheese', FoodFamily.dairy, portion: 28),
  leanMeat('lean-meat', FoodFamily.protein, portion: 57),
  egg('egg', FoodFamily.protein, portion: 50),
  pulse('pulse', FoodFamily.protein, portion: 43),
  dryPulse('dry-pulse', FoodFamily.protein, portion: 17),
  seafood('seafood', FoodFamily.protein, portion: 37, hasGoodFat: true),
  nuts('nuts', FoodFamily.protein, portion: 14, hasGoodFat: true),
  soy('soy', FoodFamily.protein, portion: 50, hasGoodFat: true),
  addedSugar('added-sugar', null),
  processedMeat('processed-meat', null),

  /// Everything else, such as oil, white rice, potatoes, fatty meat, spices.
  other('other', null);

  new(this.code, this.family, {this.portion = 1, this.hasGoodFat = false});

  /// Its name in the database.
  final String code;

  /// Null for food that doesn't make a meal healthier.
  final FoodFamily? family;

  /// One portion in grams, as the recipe weighs it.
  final double portion;

  /// Whether its own saturated fat is left out of the limit.
  final bool hasGoodFat;

  /// Whether a cook can use less of it and still have the same dish: oil,
  /// butter, a sauce, cheese or sugar, but not the eggs or the fish.
  bool get canUseLess => switch (this) {
    cheese || addedSugar || other => true,
    _ => false,
  };

  /// The group with this [code], or null when this app doesn't know it.
  static FoodGroup? fromCode(String? code) {
    for (final group in values) {
      if (group.code == code) return group;
    }

    return null;
  }
}
