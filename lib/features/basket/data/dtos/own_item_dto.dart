import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/basket/domain/entities/own_item.dart';

part 'own_item_dto.freezed.dart';
part 'own_item_dto.g.dart';

/// One of the user's own things to buy as JSON stores it.
@freezed
abstract class OwnItemDto with _$OwnItemDto {
  const factory({required String name, required bool isBought}) = _OwnItemDto;

  const new _();

  factory fromJson(Map<String, Object?> json) => _$OwnItemDtoFromJson(json);

  factory fromEntity(OwnItem item) {
    return OwnItemDto(name: item.name, isBought: item.isBought);
  }

  OwnItem toEntity() => OwnItem(name: name, isBought: isBought);
}
