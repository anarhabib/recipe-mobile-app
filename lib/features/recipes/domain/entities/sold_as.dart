import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/recipes/domain/entities/pack_kind.dart';
import 'package:nush/features/recipes/domain/entities/pack_unit.dart';

part 'sold_as.freezed.dart';

/// How a market sells an ingredient. The pack sizes are real; their sources
/// are in `assets/seed/PACK_SIZES.md`.
@freezed
sealed class SoldAs with _$SoldAs {
  /// In packs of fixed sizes, counted in one unit.
  const factory inPacks({
    required PackKind kind,
    required List<double> sizes,
    @Default(PackUnit.gram) PackUnit unit,

    /// How many grams one of the unit weighs: 0.91 for a ml of olive oil.
    @Default(1) double gramsPerUnit,
  }) = SoldInPacks;

  /// Loose, on the scales: onions, meat.
  const factory byWeight() = SoldByWeight;

  /// One by one: lemons, avocados.
  const factory byPiece() = SoldByPiece;

  /// Tied together, with no weight on it: fresh herbs.
  const factory byBunch() = SoldByBunch;

  /// Never bought: water from the tap.
  const factory never() = NeverSold;
}
