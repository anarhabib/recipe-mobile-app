import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/basket/domain/entities/basket_entry.dart';

part 'basket_entry_dto.freezed.dart';
part 'basket_entry_dto.g.dart';

/// One recipe of the basket as JSON stores it.
@freezed
abstract class BasketEntryDto with _$BasketEntryDto {
  const factory({
    required String recipeId,
    required int servings,
    required List<String> ingredientIds,
    required List<String> boughtIds,
  }) = _BasketEntryDto;

  const new _();

  factory fromJson(Map<String, Object?> json) => _$BasketEntryDtoFromJson(json);

  factory fromEntity(BasketEntry entry) {
    return BasketEntryDto(
      recipeId: entry.recipeId,
      servings: entry.servings,
      ingredientIds: entry.ingredientIds,
      // JSON has no sets, only lists.
      boughtIds: entry.boughtIds.toList(),
    );
  }

  BasketEntry toEntity() {
    return BasketEntry(
      recipeId: recipeId,
      servings: servings,
      ingredientIds: ingredientIds,
      boughtIds: boughtIds.toSet(),
    );
  }
}
