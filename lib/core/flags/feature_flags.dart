import 'package:nush/core/flags/app_version.dart';
import 'package:nush/core/flags/current_plan.dart';
import 'package:nush/core/flags/feature.dart';
import 'package:nush/core/flags/feature_access.dart';
import 'package:nush/core/flags/feature_flag.dart';
import 'package:nush/core/flags/saved_flags.dart';
import 'package:nush/core/flags/user_plan.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'feature_flags.g.dart';

/// Answers whether the user may use a feature. Widgets ask only this, and
/// never compare plans or versions themselves.
class FeatureFlags {
  const new({
    required this._flags,
    required this._plan,
    required this._version,
  });

  final Map<Feature, FeatureFlag> _flags;
  final UserPlan _plan;
  final AppVersion _version;

  /// Off for a feature without a row, so a first start without internet is
  /// safe.
  FeatureAccess accessTo(Feature feature) {
    final flag = _flags[feature];
    if (flag == null) return FeatureAccess.off;

    return flag.accessFor(plan: _plan, version: _version);
  }

  bool isOn(Feature feature) => accessTo(feature) == FeatureAccess.on;
}

/// The switches together with the user's plan and the app's version.
///
/// Watch one answer, so the widget is rebuilt only when that changes:
/// `ref.watch(featureFlagsProvider.select((f) => f.isOn(Feature.ordering)))`.
@Riverpod(keepAlive: true)
FeatureFlags featureFlags(Ref ref) {
  return FeatureFlags(
    flags: ref.watch(savedFlagsProvider),
    plan: ref.watch(currentPlanProvider),
    version: ref.watch(appVersionProvider),
  );
}
