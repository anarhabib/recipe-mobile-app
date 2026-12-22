import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/nutrition/presentation/widgets/light_pill_button.dart';

/// "Həftəlik menyun" in two weights, with the button for another menu.
class WeekMenuTitle extends StatelessWidget {
  const new({required this.onAnother, super.key});

  /// Null leaves the button out.
  final VoidCallback? onAnother;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final onAnother = this.onAnother;

    // With large text, the button goes below the headline.
    return Wrap(
      alignment: .spaceBetween,
      crossAxisAlignment: .end,
      spacing: AppSpacing.gap12,
      runSpacing: AppSpacing.gap10,
      children: [
        Semantics(
          header: true,
          child: Text.rich(
            TextSpan(
              text: '${texts.weekMenuHeadlineStart}\n',
              style: AppTypography.headlineLight,
              children: [
                TextSpan(
                  text: texts.weekMenuHeadlineEnd,
                  style: AppTypography.headlineBold,
                ),
              ],
            ),
          ),
        ),
        if (onAnother != null)
          LightPillButton(label: texts.weekMenuOther, onTap: onAnother),
      ],
    );
  }
}
