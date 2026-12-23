import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nush/core/flags/app_version.dart';
import 'package:nush/core/flags/feature_access.dart';
import 'package:nush/core/flags/user_plan.dart';

part 'feature_flag.freezed.dart';
part 'feature_flag.g.dart';

/// One row of the table `feature_flags`: the switch of one feature.
@freezed
abstract class FeatureFlag with _$FeatureFlag {
  const factory({
    required String key,
    required bool enabled,
    required UserPlan planRequired,

    /// The oldest app version that has the feature. Null means every one.
    String? minAppVersion,
  }) = _FeatureFlag;

  const new _();

  factory fromJson(Map<String, Object?> json) => _$FeatureFlagFromJson(json);

  /// What a user on [plan] may do in an app of [version].
  FeatureAccess accessFor({
    required UserPlan plan,
    required AppVersion version,
  }) {
    if (!enabled || !_isIn(version)) return FeatureAccess.off;
    if (planRequired == UserPlan.plus && plan != UserPlan.plus) {
      return FeatureAccess.needsPlus;
    }

    return FeatureAccess.on;
  }

  bool _isIn(AppVersion version) {
    final oldestText = minAppVersion;
    if (oldestText == null) return true;

    final oldest = AppVersion.tryParse(oldestText);

    return oldest != null && version.isAtLeast(oldest);
  }
}
