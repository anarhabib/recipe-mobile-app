import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/onboarding/presentation/widgets/floating_tag.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_plate.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_tag.dart';

/// The Welcome picture: the spinning plate with three floating tags.
///
/// It is laid out at the design's size and shrinks to fit smaller phones.
class WelcomeHero extends StatelessWidget {
  const new({super.key});

  // The tags rise one after another.
  static Duration _tagDelay(int index) {
    return AppDurations.tagDelay + AppDurations.tagStagger * index;
  }

  @override
  Widget build(BuildContext context) {
    const phases = WelcomeLayout.tagBobPhases;

    return FittedBox(
      fit: .scaleDown,
      child: SizedBox.fromSize(
        size: WelcomeLayout.heroSize,
        child: Stack(
          // The plate's shadow and the bobbing tags reach past the box.
          clipBehavior: .none,
          children: [
            const Positioned(
              left: WelcomeLayout.plateLeft,
              top: 0,
              child: WelcomePlate(),
            ),
            Positioned(
              left: WelcomeLayout.proteinTagLeft,
              top: WelcomeLayout.proteinTagTop,
              child: FloatingTag(
                delay: _tagDelay(0),
                phase: phases[0],
                child: const _ProteinTag(),
              ),
            ),
            Positioned(
              right: WelcomeLayout.kcalTagRight,
              top: WelcomeLayout.kcalTagTop,
              child: FloatingTag(
                delay: _tagDelay(1),
                phase: phases[1],
                child: const _KcalTag(),
              ),
            ),
            Positioned(
              right: WelcomeLayout.dishTagRight,
              top: WelcomeLayout.dishTagTop,
              child: FloatingTag(
                delay: _tagDelay(2),
                phase: phases[2],
                child: const _DishTag(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// The numbers are the example plate's, as in the design.
const _exampleProteinGrams = 32;
const _exampleKcal = 540;

class _ProteinTag extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    const dotSize = WelcomeLayout.tagDotSize;

    return WelcomeTag(
      child: Row(
        mainAxisSize: .min,
        spacing: AppSpacing.gap8,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: AppPalette.of(context).tomato,
              shape: .circle,
            ),
            child: const SizedBox.square(dimension: dotSize),
          ),
          Text(
            texts.welcomeTagProtein(_exampleProteinGrams),
            style: AppTypography.captionStrong,
          ),
        ],
      ),
    );
  }
}

class _KcalTag extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return WelcomeTag(
      isDark: true,
      child: Text(
        texts.welcomeTagKcal(_exampleKcal),
        style: AppTypography.captionStrong,
      ),
    );
  }
}

class _DishTag extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return WelcomeTag(
      isCard: true,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            texts.welcomeTagKitchen,
            style: AppTypography.micro.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          Text(texts.welcomeTagDish, style: AppTypography.titleSmall),
        ],
      ),
    );
  }
}
