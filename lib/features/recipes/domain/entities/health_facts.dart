import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/recipes/domain/entities/food_group.dart';

part 'health_facts.freezed.dart';

/// What decides whether an ingredient makes a dish healthy. The numbers are
/// grams per 100 g.
@freezed
abstract class HealthFacts with _$HealthFacts {
  const factory({
    required FoodGroup group,

    /// Saturated fat.
    required double saturates,

    /// All sugars, also the ones in fruit and milk.
    required double sugars,
    required double salt,
  }) = _HealthFacts;
}
