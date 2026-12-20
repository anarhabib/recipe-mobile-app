import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal_line.dart';

part 'own_meal_line_dto.freezed.dart';
part 'own_meal_line_dto.g.dart';

/// One ingredient of an own meal as JSON stores it.
@freezed
abstract class OwnMealLineDto with _$OwnMealLineDto {
  const factory({required String ingredientId, required double amount}) =
      _OwnMealLineDto;

  const new _();

  factory fromJson(Map<String, Object?> json) => _$OwnMealLineDtoFromJson(json);

  factory fromEntity(OwnMealLine line) {
    return OwnMealLineDto(ingredientId: line.ingredientId, amount: line.amount);
  }

  OwnMealLine toEntity() {
    return OwnMealLine(ingredientId: ingredientId, amount: amount);
  }
}
