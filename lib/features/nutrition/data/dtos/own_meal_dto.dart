import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/nutrition/data/dtos/own_meal_line_dto.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal.dart';

part 'own_meal_dto.freezed.dart';
part 'own_meal_dto.g.dart';

/// One of the user's own meals as JSON stores it, on the phone and in the
/// account's `own_meals.lines` column.
@freezed
abstract class OwnMealDto with _$OwnMealDto {
  const factory({
    required String id,
    required String name,
    required int servings,
    required List<OwnMealLineDto> lines,
    @Default(false) bool isHidden,
    @Default(false) bool isEstimate,
  }) = _OwnMealDto;

  const new _();

  factory fromJson(Map<String, Object?> json) => _$OwnMealDtoFromJson(json);

  factory fromEntity(OwnMeal meal) {
    return OwnMealDto(
      id: meal.id,
      name: meal.name,
      servings: meal.servings,
      lines: [for (final line in meal.lines) OwnMealLineDto.fromEntity(line)],
      isHidden: meal.isHidden,
      isEstimate: meal.isEstimate,
    );
  }

  OwnMeal toEntity() {
    return OwnMeal(
      id: id,
      name: name,
      servings: servings,
      lines: [for (final line in lines) line.toEntity()],
      isHidden: isHidden,
      isEstimate: isEstimate,
    );
  }
}
