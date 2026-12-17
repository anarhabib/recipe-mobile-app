import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/animate_once.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';

/// The three-line Welcome headline and the paragraph under it.
///
/// Each line rises out of a blur, one after another (animation 3). The
/// paragraph comes with the last line. Lines wrap when a language needs more
/// room.
class WelcomeHeadline extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final headlineStyle = theme.textTheme.displayLarge;

    return Column(
      crossAxisAlignment: .start,
      children: [
        _Reveal(
          order: 0,
          child: Text(texts.welcomeHeadlineLine1, style: headlineStyle),
        ),
        _Reveal(
          order: 1,
          child: Row(
            spacing: AppSpacing.gap10,
            children: [
              const _ForkPill(),
              Flexible(
                child: Text(
                  texts.welcomeHeadlineLine2,
                  style: headlineStyle?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
        _Reveal(
          order: 2,
          child: Text(texts.welcomeHeadlineLine3, style: headlineStyle),
        ),
        const SizedBox(height: AppSpacing.gap16),
        _Reveal(
          order: 2,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: WelcomeLayout.bodyMaxWidth,
            ),
            child: Text(
              texts.welcomeBody,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Rises [child] 28 px out of an 8 px blur. Each [order] starts a little
/// later than the one before.
class _Reveal extends StatelessWidget {
  const new({required this.order, required this.child});

  final int order;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    const duration = AppDurations.headlineReveal;
    final delay =
        AppDurations.headlineDelay + AppDurations.headlineStagger * order;
    const blur = WelcomeLayout.revealBlur;

    return child
        .animateOnce(context, delay: delay)
        .fadeIn(duration: duration, curve: AppCurves.smoothOut)
        .moveY(
          begin: WelcomeLayout.revealRise,
          end: 0,
          duration: duration,
          curve: AppCurves.smoothOut,
        )
        .blur(
          begin: const Offset(blur, blur),
          end: Offset.zero,
          duration: duration,
          curve: AppCurves.smoothOut,
        );
  }
}

/// The small white pill with a fork and knife, inside the second line.
class _ForkPill extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ExcludeSemantics(
      child: Container(
        width: WelcomeLayout.headlinePill.width,
        height: WelcomeLayout.headlinePill.height,
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: AppRadii.pill,
          boxShadow: AppShadows.small,
        ),
        child: Icon(
          Icons.restaurant,
          size: WelcomeLayout.headlineIcon,
          color: colors.primary,
        ),
      ),
    );
  }
}
