import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/utils/clock.dart';
import 'package:nush/features/cooking/data/phone_timer_notifier.dart';
import 'package:nush/features/cooking/domain/timer_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'timer_notices.g.dart';

/// The phone's notifications for the step timer. Kept, because they are set
/// up only once.
@Riverpod(keepAlive: true)
TimerNotifier timerNotices(Ref ref) {
  return PhoneTimerNotifier(
    texts: () => lookupAppLocalizations(ref.read(appLocaleProvider)),
    clock: ref.watch(clockProvider),
  );
}
