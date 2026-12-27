import 'dart:typed_data';

import 'package:nush/core/errors/result.dart';
import 'package:nush/features/food_ai/domain/entities/fridge_scan.dart';
import 'package:nush/features/food_ai/domain/entities/meal_idea.dart';
import 'package:nush/features/food_ai/domain/entities/plate_guess.dart';

/// Asks the AI. Every call uses one of the user's turns of the day, so the
/// app asks only after a tap.
abstract interface class FoodAiRepository {
  /// What is on the plate in [photo], a JPEG.
  Future<Result<PlateGuess>> plate(
    Uint8List photo, {
    required String languageCode,
  });

  /// The ingredients seen in [photo], a JPEG.
  Future<Result<FridgeScan>> fridge(Uint8List photo);

  /// A meal from the ingredients with [atHomeIds], without any of
  /// [avoidIds].
  Future<Result<MealIdea>> idea(
    Set<String> atHomeIds, {
    required String languageCode,
    Set<String> avoidIds = const {},
  });
}
