import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/nutrition/domain/entities/diary_meal.dart';
import 'package:nush/features/recipes/domain/entities/diet.dart';
import 'package:nush/features/recipes/domain/entities/nutrition.dart';

part 'menu_request.freezed.dart';

/// What the user wants from the week menu.
@freezed
abstract class MenuRequest with _$MenuRequest {
  const factory({
    /// The days to fill, in order, at midnight.
    required List<DateTime> days,

    /// The goals for one day.
    required Nutrition goals,

    /// Already planned on [days]. They stay, and the menu fits around them.
    @Default(<DiaryMeal>[]) List<DiaryMeal> kept,

    /// Only dishes for this diet. Null means every dish.
    Diet? diet,
    @Default(false) bool isHealthyOnly,

    /// Whether a dinner is also the next day's lunch.
    @Default(true) bool cooksAhead,

    /// Whether no dish is chosen twice, as long as there are enough.
    @Default(false) bool avoidsRepeats,

    /// What is at home, when dishes made with it should come first. Null
    /// when that doesn't matter.
    Set<String>? pantryIds,

    /// Another number gives another menu; the same one the same menu.
    @Default(0) int variant,
  }) = _MenuRequest;
}
