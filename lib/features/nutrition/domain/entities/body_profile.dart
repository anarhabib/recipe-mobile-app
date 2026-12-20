import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mise/features/nutrition/domain/entities/activity_level.dart';
import 'package:mise/features/nutrition/domain/entities/body_sex.dart';
import 'package:mise/features/nutrition/domain/entities/weight_aim.dart';

part 'body_profile.freezed.dart';

/// What the user told about their body, to work out their goals from.
@freezed
abstract class BodyProfile with _$BodyProfile {
  const factory({
    required BodySex sex,
    required int age,
    required double heightCm,
    required double weightKg,
    required ActivityLevel activity,
    required WeightAim aim,
  }) = _BodyProfile;

  const new _();

  /// The formula was made from adults, so it isn't used for children.
  static const minAge = 18;
  static const maxAge = 80;
  static const minHeight = 120.0;
  static const maxHeight = 230.0;
  static const minWeight = 35.0;
  static const maxWeight = 250.0;

  /// Whether the numbers can be a real adult's.
  bool get isPossible =>
      age >= minAge &&
      age <= maxAge &&
      heightCm >= minHeight &&
      heightCm <= maxHeight &&
      weightKg >= minWeight &&
      weightKg <= maxWeight;
}
