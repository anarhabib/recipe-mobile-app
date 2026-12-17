import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/onboarding/presentation/widgets/splash_overlay.dart';
import 'package:mise/features/onboarding/presentation/widgets/start_cooking_button.dart';
import 'package:mise/features/onboarding/presentation/widgets/step_dots.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_backdrop.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_headline.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_hero.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_top_bar.dart';

/// The first screen: a splash, then the plate, the headline and Start
/// cooking. Design: `design/screens/Main.dc.html`.
class WelcomeScreen extends StatelessWidget {
  const new({super.key});

  // `go`, not `push`: the back button should not return to Welcome.
  void _openDiscover(BuildContext context) {
    context.goNamed(AppRoute.discover.name);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: WelcomeBackdrop()),
          SafeArea(
            // The picture uses the full width, so it keeps the design's size
            // on a 390 px phone. Only the text and buttons get side padding.
            child: Column(
              crossAxisAlignment: .stretch,
              children: [
                const SizedBox(height: AppSpacing.screenTop),
                _Side(
                  child: WelcomeTopBar(onSkip: () => _openDiscover(context)),
                ),
                const SizedBox(height: AppSpacing.gap18),
                // The picture takes the room that is left over.
                const Expanded(child: WelcomeHero()),
                const SizedBox(height: AppSpacing.gap22),
                const _Side(child: WelcomeHeadline()),
                const SizedBox(height: AppSpacing.gap22),
                _Side(
                  child: Row(
                    spacing: AppSpacing.gap16,
                    children: [
                      const StepDots(current: 1, total: 3),
                      Expanded(
                        child: StartCookingButton(
                          onStart: () => _openDiscover(context),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.gap16),
              ],
            ),
          ),
          const Positioned.fill(child: SplashOverlay()),
        ],
      ),
    );
  }
}

/// Welcome's side padding, for everything except the picture.
class _Side extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: AppSpacing.screenSideWide),
      child: child,
    );
  }
}
