import 'package:nush/features/recipes/domain/entities/nutrition.dart';

/// What one serving of our recipe weighs and gives, and whether the meal has
/// its amounts now.
class OurPortion {
  const new({
    required this.grams,
    required this.nutrition,
    required this.isUsed,
  });

  final double grams;
  final Nutrition nutrition;
  final bool isUsed;
}
