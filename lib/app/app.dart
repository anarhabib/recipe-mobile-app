import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/opening/opening_splash.dart';
import 'package:mise/app/router/app_router.dart';
import 'package:mise/core/flags/feature_flags.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_theme.dart';
import 'package:mise/core/utils/today.dart';

/// The root widget: theme, language and the router.
///
/// It also looks at the date again when the app comes back to the front, so
/// the Diary moves on to a new day.
class App extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<App> createState() => _AppState();
}

class _AppState extends ConsumerState<App> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    // Asks the server for the feature switches once, while the opening plays.
    ref.read(featureFlagsProvider);
    _lifecycle = AppLifecycleListener(
      // On the same day the date is equal, and nothing is rebuilt.
      onResume: () => ref.invalidate(todayProvider),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      // The ribbon would cover the basket's number on Recipe detail.
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      theme: AppTheme.light,
      locale: ref.watch(appLocaleProvider),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      // Above every screen, so it plays at each start.
      builder: (context, screens) =>
          OpeningSplash(child: screens ?? const SizedBox.shrink()),
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}
