import 'dart:typed_data';

import 'package:image/image.dart' as images;
import 'package:nush/core/errors/result.dart';
import 'package:nush/features/food_ai/data/food_photo.dart';
import 'package:nush/features/food_ai/domain/entities/fridge_scan.dart';
import 'package:nush/features/food_ai/domain/entities/plate_guess.dart';
import 'package:nush/features/food_ai/domain/repositories/food_ai_repository.dart';

/// An AI that gives the answers a test puts in, and counts the questions.
class FakeFoodAi implements FoodAiRepository {
  new({this.plateAnswer, this.fridgeAnswer});

  Result<PlateGuess>? plateAnswer;
  Result<FridgeScan>? fridgeAnswer;

  int asked = 0;

  @override
  Future<Result<PlateGuess>> plate(
    Uint8List photo, {
    required String languageCode,
  }) async {
    asked++;

    return plateAnswer!;
  }

  @override
  Future<Result<FridgeScan>> fridge(Uint8List photo) async {
    asked++;

    return fridgeAnswer!;
  }
}

/// A camera that always gives the same small photo.
FoodPhotoTaker fakeFoodCamera() {
  final photo = images.encodeJpg(images.Image(width: 8, height: 8));

  return () async => Ok(photo);
}
