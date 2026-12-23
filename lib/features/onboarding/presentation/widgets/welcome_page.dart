import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_shadows.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/features/onboarding/presentation/welcome_pages.dart';
import 'package:nush/features/onboarding/presentation/widgets/welcome_layout.dart';

/// The texts of one Welcome page over its photo: the headline at the top
/// and the features at the bottom.
class WelcomePage extends StatelessWidget {
  const new({required this.texts, super.key});

  final WelcomePageTexts texts;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: AppSpacing.screenSideWide),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          _Headline(light: texts.light, bold: texts.bold),
          const Spacer(),
          for (final (icon, text) in texts.features) ...[
            _Feature(icon: icon, text: text),
            const SizedBox(height: AppSpacing.gap14),
          ],
        ],
      ),
    );
  }
}

class _Headline extends StatelessWidget {
  const new({required this.light, required this.bold});

  final String light;
  final String bold;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      color: Theme.of(context).colorScheme.surface,
      shadows: AppShadows.textOnPhoto,
    );

    // The lines never wrap: when a language needs more room than the
    // screen has, the whole headline shrinks evenly.
    return Semantics(
      header: true,
      child: FittedBox(
        fit: .scaleDown,
        alignment: .centerLeft,
        child: Text.rich(
          TextSpan(
            text: '$light\n',
            style: AppTypography.welcomeHeadline.merge(style),
            children: [
              TextSpan(text: bold, style: AppTypography.welcomeHeadlineBold),
            ],
          ),
        ),
      ),
    );
  }
}

/// One thing Nush can do: a white icon in a dark glass circle and a short
/// sentence.
class _Feature extends StatelessWidget {
  const new({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final white = Theme.of(context).colorScheme.surface;

    return Row(
      spacing: AppSpacing.gap12,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: AppGlass.darkCircle,
            shape: .circle,
            border: Border.all(
              color: white.withValues(alpha: AppGlass.tintedBorder),
            ),
          ),
          child: SizedBox.square(
            dimension: WelcomeLayout.featureCircle,
            child: Icon(icon, size: WelcomeLayout.featureIcon, color: white),
          ),
        ),
        Expanded(
          child: Text(text, style: AppTypography.body.copyWith(color: white)),
        ),
      ],
    );
  }
}
