import 'package:freezed_annotation/freezed_annotation.dart';

part 'nutrition.freezed.dart';

/// Energy and nutrients of some amount of food: per 100 g for an
/// ingredient, and later per serving for a recipe.
@freezed
abstract class Nutrition with _$Nutrition {
  const factory({
    required double calories,
    required double protein,
    required double carbs,
    required double fat,
    required double fiber,
  }) = _Nutrition;
}
