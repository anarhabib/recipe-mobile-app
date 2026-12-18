import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/onboarding/data/welcome_seen.dart';
import 'package:mise/features/onboarding/presentation/widgets/splash_overlay.dart';
import 'package:mise/features/onboarding/presentation/widgets/start_cooking_button.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_headline.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_photo.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_reveal.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_top_bar.dart';

/// The first screen: a splash, then one full-screen dish photo with the
/// white headline and Start cooking over it. Design:
/// `design/screens/Main.dc.html` (v3).
class WelcomeScreen extends ConsumerWidget {
  const new({super.key});

  // `go`, not `push`: the back button should not return to Welcome.
  void _finish(BuildContext context, WidgetRef ref) {
    ref.read(welcomeSeenProvider.notifier).markSeen();
    context.goNamed(AppRoute.discover.name);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;

    // Light status bar icons over the dark photo.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: colors.inverseSurface,
        body: Stack(
          children: [
            const Positioned.fill(child: WelcomePhoto()),
            SafeArea(
              minimum: const .symmetric(horizontal: AppSpacing.screenSideWide),
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  const SizedBox(height: AppSpacing.screenTop),
                  WelcomeTopBar(onSkip: () => _finish(context, ref)),
                  const SizedBox(height: AppSpacing.gap14),
                  const WelcomeHeadline(),
                  const Spacer(),
                  const _Body(),
                  const SizedBox(height: AppSpacing.gap22),
                  StartCookingButton(onStart: () => _finish(context, ref)),
                  const SizedBox(height: AppSpacing.gap16),
                ],
              ),
            ),
            const Positioned.fill(child: SplashOverlay()),
          ],
        ),
      ),
    );
  }
}

/// The paragraph above Start cooking. It rises with the headline's last
/// line.
class _Body extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final white = Theme.of(context).colorScheme.surface;

    return WelcomeReveal(
      order: 2,
      child: Align(
        alignment: .centerLeft,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: WelcomeLayout.bodyMaxWidth,
          ),
          child: Text(
            AppLocalizations.of(context).welcomeBody,
            style: AppTypography.body.copyWith(
              color: white.withValues(alpha: WelcomeLayout.bodyOpacity),
            ),
          ),
        ),
      ),
    );
  }
}
