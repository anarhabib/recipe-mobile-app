import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/basket/domain/entities/own_amount.dart';
import 'package:nush/features/basket/domain/entities/own_item.dart';

part 'own_item_dto.freezed.dart';
part 'own_item_dto.g.dart';

/// One of the user's own things to buy as JSON stores it.
@freezed
abstract class OwnItemDto with _$OwnItemDto {
  const factory({
    required String name,
    required bool isBought,

    /// Missing when no amount was typed.
    double? amount,
    OwnUnit? unit,
  }) = _OwnItemDto;

  const new _();

  factory fromJson(Map<String, Object?> json) => _$OwnItemDtoFromJson(json);

  factory fromEntity(OwnItem item) {
    return OwnItemDto(
      name: item.name,
      isBought: item.isBought,
      amount: item.amount?.value,
      unit: item.amount?.unit,
    );
  }

  OwnItem toEntity() {
    final value = amount;
    final unit = this.unit;

    return OwnItem(
      name: name,
      amount: value == null || unit == null ? null : OwnAmount(value, unit),
      isBought: isBought,
    );
  }
}
