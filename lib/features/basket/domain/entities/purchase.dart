import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/recipes/domain/entities/pack_kind.dart';
import 'package:mise/features/recipes/domain/entities/pack_unit.dart';

part 'purchase.freezed.dart';

/// What to take from the shelf, which is often more than a recipe needs.
@freezed
sealed class Purchase with _$Purchase {
  /// [count] packs of the same [size], such as 2 packs of 500 g.
  const factory packs({
    required int count,
    required PackKind kind,
    required double size,
    required PackUnit unit,
  }) = PurchasePacks;

  /// So many [grams] on the scales.
  const factory weight(double grams) = PurchaseWeight;

  const factory pieces(int count) = PurchasePieces;

  /// By the bunch. How many is up to the user: bunches have no weight on
  /// them.
  const factory bunches() = PurchaseBunches;

  /// Exactly what is needed, because no real pack size is known.
  const factory asNeeded() = PurchaseAsNeeded;
}
