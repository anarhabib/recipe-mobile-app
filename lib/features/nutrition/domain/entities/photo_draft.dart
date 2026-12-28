import 'dart:typed_data';

import 'package:nush/features/nutrition/domain/entities/own_meal.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_line.dart';

/// A meal judged from a photo, for the user to correct before it is logged.
class PhotoDraft {
  const new({
    required this.meal,
    required this.photo,
    this.recipeId,
    this.ourLines = const [],
  });

  /// With the amounts the AI judged.
  final OwnMeal meal;
  final Uint8List photo;

  /// Our recipe that the plate looks like, or null.
  final String? recipeId;

  /// One serving of [recipeId], empty without one.
  final List<OwnMealLine> ourLines;
}
