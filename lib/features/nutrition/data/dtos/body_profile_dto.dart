import 'package:nush/features/nutrition/domain/entities/activity_level.dart';
import 'package:nush/features/nutrition/domain/entities/body_profile.dart';
import 'package:nush/features/nutrition/domain/entities/body_sex.dart';
import 'package:nush/features/nutrition/domain/entities/weight_aim.dart';

/// The body profile as JSON.
abstract final class BodyProfileDto {
  static Map<String, Object?> toJson(BodyProfile body) {
    return {
      'sex': body.sex.name,
      'age': body.age,
      'height_cm': body.heightCm,
      'weight_kg': body.weightKg,
      'activity': body.activity.name,
      'aim': body.aim.name,
    };
  }

  /// Null when this app can't read it.
  static BodyProfile? read(Object? json) {
    if (json case {
      'sex': final String sexName,
      'age': final int age,
      'height_cm': final num height,
      'weight_kg': final num weight,
      'activity': final String activityName,
      'aim': final String aimName,
    }) {
      final sex = BodySex.values.asNameMap()[sexName];
      final activity = ActivityLevel.values.asNameMap()[activityName];
      final aim = WeightAim.values.asNameMap()[aimName];
      if (sex == null || activity == null || aim == null) return null;

      final body = BodyProfile(
        sex: sex,
        age: age,
        heightCm: height.toDouble(),
        weightKg: weight.toDouble(),
        activity: activity,
        aim: aim,
      );

      return body.isPossible ? body : null;
    }

    return null;
  }
}
