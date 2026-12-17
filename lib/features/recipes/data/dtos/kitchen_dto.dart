import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/core/l10n/localized_text.dart';
import 'package:mise/features/recipes/domain/entities/kitchen.dart';

part 'kitchen_dto.freezed.dart';
part 'kitchen_dto.g.dart';

/// A kitchen exactly as the JSON stores it.
@freezed
abstract class KitchenDto with _$KitchenDto {
  const factory({
    required String id,
    required LocalizedText name,
    required LocalizedText shortName,
    String? image,
  }) = _KitchenDto;

  const new _();

  factory fromJson(Map<String, Object?> json) => _$KitchenDtoFromJson(json);

  Kitchen toEntity() {
    return Kitchen(id: id, name: name, shortName: shortName, image: image);
  }
}
