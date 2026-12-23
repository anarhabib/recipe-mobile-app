import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/features/nutrition/data/phone_goal_notifier.dart';
import 'package:nush/features/nutrition/domain/goal_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'goal_notifier_provider.g.dart';

/// The phone's notifications about the calorie goal.
@Riverpod(keepAlive: true)
GoalNotifier phoneGoalNotices(Ref ref) {
  return PhoneGoalNotifier(
    texts: () => lookupAppLocalizations(ref.read(appLocaleProvider)),
  );
}
