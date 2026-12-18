import 'package:flutter_test/flutter_test.dart';
import 'package:mise/features/recipes/data/dtos/sold_dto.dart';
import 'package:mise/features/recipes/domain/entities/pack_kind.dart';
import 'package:mise/features/recipes/domain/entities/pack_unit.dart';
import 'package:mise/features/recipes/domain/entities/sold_as.dart';

void main() {
  test('reads a bottle in millilitres', () {
    final dto = SoldDto.fromJson({
      'as': 'pack',
      'in': 'bottle',
      'sizes': [250, 500],
      'unit': 'ml',
      'grams_per_unit': 0.91,
    });

    expect(
      dto.toEntity(),
      const SoldAs.inPacks(
        kind: PackKind.bottle,
        sizes: [250, 500],
        unit: PackUnit.millilitre,
        gramsPerUnit: 0.91,
      ),
    );
  });

  test('reads the ways without packs', () {
    SoldAs sold(String way) => SoldDto.fromJson({'as': way}).toEntity();

    expect(sold('weight'), const SoldAs.byWeight());
    expect(sold('piece'), const SoldAs.byPiece());
    expect(sold('bunch'), const SoldAs.byBunch());
    expect(sold('never'), const SoldAs.never());
  });

  test('refuses unknown codes and packs without a size', () {
    for (final json in <Map<String, Object?>>[
      {'as': 'box'},
      {'as': 'pack'},
      {
        'as': 'pack',
        'sizes': [0],
      },
      {
        'as': 'pack',
        'in': 'bag',
        'sizes': [1],
      },
    ]) {
      expect(SoldDto.fromJson(json).toEntity, throwsFormatException);
    }
  });
}
