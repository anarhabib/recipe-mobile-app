import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/opening/opening_splash.dart';
import 'package:nush/app/router/account_steps.dart';
import 'package:nush/app/router/app_router.dart';
import 'package:nush/app/router/link_follower.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/app/sync/account_sync.dart';
import 'package:nush/app/upright_phone.dart';
import 'package:nush/core/flags/feature_flags.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_theme.dart';
import 'package:nush/core/utils/today.dart';
import 'package:nush/features/community/data/friend_sync.dart';
import 'package:nush/features/nutrition/data/food_joke_notices.dart';
import 'package:nush/features/nutrition/data/goal_notices.dart';
import 'package:nush/features/profile/data/account_store.dart';
import 'package:nush/features/profile/domain/entities/account_state.dart';

/// The root widget: theme, language and the router.
///
/// It also looks at the date again when the app comes back to the front, so
/// the Diary moves on to a new day.
class App extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<App> createState() => _AppState();
}

class _AppState extends ConsumerState<App> with WidgetsBindingObserver {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Asks the server for the feature switches once, while the opening plays.
    ref.read(featureFlagsProvider);
    // Listening keeps them at work while the app is open.
    ref
      ..listenManual(accountSyncProvider, (_, _) {})
      ..listenManual(friendSyncProvider, (_, _) {})
      ..listenManual(linkFollowerProvider, (_, _) {})
      ..listenManual(goalNoticesProvider, (_, _) {})
      ..listenManual(foodJokeNoticesProvider, (_, _) {});
    _lifecycle = AppLifecycleListener(
      onResume: _onResume,
      onHide: () => unawaited(ref.read(accountSyncProvider.notifier).onHide()),
    );
  }

  void _onResume() {
    // On the same day the date is equal, and nothing is rebuilt.
    ref.invalidate(todayProvider);
    unawaited(ref.read(accountSyncProvider.notifier).onResume());
    unawaited(ref.read(friendSyncProvider.notifier).loadIfOld());
  }

  @override
  void didChangeLocales(List<Locale>? locales) {
    ref.invalidate(deviceLocalesProvider);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _lifecycle.dispose();
    super.dispose();
  }

  /// Opens the page the account needs next, such as picking a name after
  /// the first sign-in.
  void _followAccount(AccountState? before, AccountState now) {
    final steps = accountSteps(before, now);
    if (steps == null) return;

    final router = ref.read(appRouterProvider)..goNamed(AppRoute.profile.name);
    for (final step in steps) {
      unawaited(router.pushNamed(step.name));
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(accountStoreProvider, _followAccount);

    return MaterialApp.router(
      // The ribbon would cover the basket's number on Recipe detail.
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      locale: ref.watch(appLocaleProvider),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      // Above every screen, so it plays at each start.
      builder: (context, screens) => UprightPhone(
        child: OpeningSplash(child: screens ?? const SizedBox.shrink()),
      ),
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}
