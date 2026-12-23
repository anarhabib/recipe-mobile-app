import 'package:flutter_test/flutter_test.dart';
import 'package:nush/core/flags/app_version.dart';
import 'package:nush/core/flags/feature_access.dart';
import 'package:nush/core/flags/feature_flag.dart';
import 'package:nush/core/flags/user_plan.dart';

void main() {
  FeatureAccess access({
    bool enabled = true,
    UserPlan needs = UserPlan.free,
    String? minAppVersion,
    UserPlan plan = UserPlan.free,
    AppVersion version = const AppVersion(1, 4, 0),
  }) {
    final flag = FeatureFlag(
      key: 'ordering',
      enabled: enabled,
      planRequired: needs,
      minAppVersion: minAppVersion,
    );

    return flag.accessFor(plan: plan, version: version);
  }

  test('the switch decides for a free feature', () {
    expect(access(), FeatureAccess.on);
    expect(access(enabled: false), FeatureAccess.off);
    expect(access(plan: UserPlan.plus), FeatureAccess.on);
  });

  test('a Plus feature needs the Plus plan', () {
    expect(access(needs: UserPlan.plus), FeatureAccess.needsPlus);
    expect(access(needs: UserPlan.plus, plan: UserPlan.plus), FeatureAccess.on);
  });

  test('a switched off Plus feature is off, not locked', () {
    expect(access(enabled: false, needs: UserPlan.plus), FeatureAccess.off);
  });

  test('an older app keeps the feature off', () {
    expect(access(minAppVersion: '1.4.0'), FeatureAccess.on);
    expect(access(minAppVersion: '1.5.0'), FeatureAccess.off);
    expect(
      access(minAppVersion: '1.5.0', needs: UserPlan.plus),
      FeatureAccess.off,
    );
  });

  test('an unknown version keeps the feature off', () {
    expect(
      access(minAppVersion: '1.0.0', version: AppVersion.unknown),
      FeatureAccess.off,
    );
    expect(access(minAppVersion: 'soon'), FeatureAccess.off);
  });
}
