import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_reveal.dart';

/// The white three-line headline over the Welcome photo. Two round dish
/// photos sit inside the first two lines and rise with them (animations 3
/// and 4).
class WelcomeHeadline extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final white = Theme.of(context).colorScheme.surface;
    final style = AppTypography.welcomeHeadline.copyWith(
      color: white,
      shadows: AppShadows.textOnPhoto,
    );

    // The lines never wrap: when a language needs more room than the
    // screen has, the whole headline shrinks evenly, so it keeps its three
    // lines and each photo stays next to its word.
    return Semantics(
      header: true,
      child: FittedBox(
        fit: .scaleDown,
        alignment: .centerLeft,
        child: Column(
          crossAxisAlignment: .start,
          children: [
            WelcomeReveal(
              order: 0,
              child: _ChipLine(
                text: Text(texts.welcomeHeadlineLine1, style: style),
                chip: _PhotoChip(WelcomeLayout.chipPhotos[0]),
                chipFirst: false,
              ),
            ),
            WelcomeReveal(
              order: 1,
              child: _ChipLine(
                text: Text(texts.welcomeHeadlineLine2, style: style),
                chip: _PhotoChip(WelcomeLayout.chipPhotos[1]),
                chipFirst: true,
              ),
            ),
            WelcomeReveal(
              order: 2,
              child: Text(
                texts.welcomeHeadlineLine3,
                style: AppTypography.welcomeHeadlineBold.copyWith(
                  color: white,
                  shadows: AppShadows.textOnPhoto,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A headline line with a photo chip before or after its words.
class _ChipLine extends StatelessWidget {
  const new({required this.text, required this.chip, required this.chipFirst});

  final Widget text;
  final Widget chip;
  final bool chipFirst;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: .min,
      spacing: AppSpacing.gap10,
      children: chipFirst ? [chip, text] : [text, chip],
    );
  }
}

/// A small round dish photo with a white ring. Decoration only.
class _PhotoChip extends StatelessWidget {
  const new(this.image);

  final String image;

  @override
  Widget build(BuildContext context) {
    final white = Theme.of(context).colorScheme.surface;
    const size = WelcomeLayout.chipSize;
    final pixels = (size * MediaQuery.devicePixelRatioOf(context)).round();

    return ExcludeSemantics(
      child: DecoratedBox(
        position: .foreground,
        decoration: BoxDecoration(
          shape: .circle,
          border: Border.all(
            color: white.withValues(alpha: WelcomeLayout.chipRingOpacity),
            width: WelcomeLayout.chipRing,
          ),
        ),
        child: ClipOval(
          child: Image.asset(
            image,
            width: size,
            height: size,
            fit: .cover,
            cacheWidth: pixels,
            excludeFromSemantics: true,
            errorBuilder: (context, error, stackTrace) =>
                const SizedBox.square(dimension: size),
          ),
        ),
      ),
    );
  }
}
