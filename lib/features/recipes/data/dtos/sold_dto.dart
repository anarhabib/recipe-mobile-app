import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/recipes/domain/entities/pack_kind.dart';
import 'package:nush/features/recipes/domain/entities/pack_unit.dart';
import 'package:nush/features/recipes/domain/entities/sold_as.dart';

part 'sold_dto.freezed.dart';
part 'sold_dto.g.dart';

/// How an ingredient is sold, as the JSON stores it
/// (`assets/seed/README.md`).
@freezed
abstract class SoldDto with _$SoldDto {
  const factory({
    @JsonKey(name: 'as') required String way,
    @JsonKey(name: 'in') @Default('pack') String kind,
    @Default(<double>[]) List<double> sizes,
    @Default('g') String unit,
    @Default(1) double gramsPerUnit,
  }) = _SoldDto;

  const new _();

  factory fromJson(Map<String, Object?> json) => _$SoldDtoFromJson(json);

  /// Throws a [FormatException] for an unknown code or packs without sizes.
  SoldAs toEntity() {
    return switch (way) {
      'pack' => _packs(),
      'weight' => const SoldAs.byWeight(),
      'piece' => const SoldAs.byPiece(),
      'bunch' => const SoldAs.byBunch(),
      'never' => const SoldAs.never(),
      _ => throw FormatException('Unknown way of selling', way),
    };
  }

  SoldAs _packs() {
    final knownKind = PackKind.fromCode(kind);
    final knownUnit = PackUnit.fromCode(unit);
    final isValid = sizes.isNotEmpty && sizes.every((size) => size > 0);
    if (knownKind == null || knownUnit == null || !isValid) {
      throw FormatException('Bad pack', '$this');
    }

    return SoldAs.inPacks(
      kind: knownKind,
      sizes: sizes,
      unit: knownUnit,
      gramsPerUnit: gramsPerUnit,
    );
  }
}
