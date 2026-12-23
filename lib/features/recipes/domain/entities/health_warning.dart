import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/features/recipes/domain/entities/health_limit.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';

part 'health_warning.freezed.dart';

/// A serving has more of something than is good.
@freezed
abstract class HealthWarning with _$HealthWarning {
  const factory({
    required HealthLimit limit,

    /// How much one serving has.
    required double grams,

    /// What to use less of, or null when a cook can't change much: the salt
    /// of canned beans, the fat of eggs.
    Ingredient? useLess,
  }) = _HealthWarning;
}
