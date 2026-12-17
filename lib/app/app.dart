import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_theme.dart';

/// The root widget: theme, language and the first screen.
class App extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      theme: AppTheme.light,
      locale: ref.watch(appLocaleProvider),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const _StartPlaceholder(),
    );
  }
}

// Shows that the theme, fonts and language work. Task 2.6 replaces it with
// the router and the four tabs.
class _StartPlaceholder extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const .symmetric(horizontal: AppSpacing.screenSideWide),
          child: Text(
            texts.welcomeTagline,
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: .center,
          ),
        ),
      ),
    );
  }
}
