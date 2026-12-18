import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/onboarding/presentation/providers/welcome_recipe.dart';
import 'package:mise/features/onboarding/presentation/widgets/floating_tag.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_plate.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_tag.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';
import 'package:mise/features/recipes/domain/services/nutrition_calculator.dart';

/// The Welcome picture: the dish photo with three floating tags, which show
/// the dish's real protein and calories per serving.
///
/// It is laid out at the design's size and shrinks to fit smaller phones.
/// Until the dish has loaded, or if it fails to, the tags are empty. They
/// are built from the first frame anyway: their entrance animations start
/// timers, which must not begin late.
class WelcomeHero extends ConsumerWidget {
  const new({super.key});

  // The tags rise one after another.
  static Duration _tagDelay(int index) {
    return AppDurations.tagDelay + AppDurations.tagStagger * index;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipe = ref.watch(welcomeRecipeProvider).value;
    const phases = WelcomeLayout.tagBobPhases;

    return FittedBox(
      fit: .scaleDown,
      child: SizedBox.fromSize(
        size: WelcomeLayout.heroSize,
        child: Stack(
          // The photo's shadow and the bobbing tags reach past the box.
          clipBehavior: .none,
          children: [
            Positioned(
              left: WelcomeLayout.plateLeft,
              top: 0,
              child: WelcomePlate(recipe: recipe),
            ),
            Positioned(
              left: WelcomeLayout.proteinTagLeft,
              top: WelcomeLayout.proteinTagTop,
              child: FloatingTag(
                delay: _tagDelay(0),
                phase: phases[0],
                child: recipe == null
                    ? const SizedBox.shrink()
                    : _ProteinTag(recipe: recipe),
              ),
            ),
            Positioned(
              right: WelcomeLayout.kcalTagRight,
              top: WelcomeLayout.kcalTagTop,
              child: FloatingTag(
                delay: _tagDelay(1),
                phase: phases[1],
                child: recipe == null
                    ? const SizedBox.shrink()
                    : _KcalTag(recipe: recipe),
              ),
            ),
            Positioned(
              right: WelcomeLayout.dishTagRight,
              top: WelcomeLayout.dishTagTop,
              child: FloatingTag(
                delay: _tagDelay(2),
                phase: phases[2],
                child: recipe == null
                    ? const SizedBox.shrink()
                    : _DishTag(recipe: recipe),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProteinTag extends StatelessWidget {
  const new({required this.recipe});

  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final grams = NutritionCalculator.perServing(recipe).protein.round();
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
            texts.welcomeTagProtein(grams),
            style: AppTypography.captionStrong,
          ),
        ],
      ),
    );
  }
}

class _KcalTag extends StatelessWidget {
  const new({required this.recipe});

  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final kcal = NutritionCalculator.perServing(recipe).calories.round();

    return WelcomeTag(
      isDark: true,
      child: Text(
        texts.welcomeTagKcal(kcal),
        style: AppTypography.captionStrong,
      ),
    );
  }
}

class _DishTag extends ConsumerWidget {
  const new({required this.recipe});

  final Recipe recipe;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final language = ref.watch(appLocaleProvider).languageCode;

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
          Text(recipe.title.resolve(language), style: AppTypography.titleSmall),
        ],
      ),
    );
  }
}
