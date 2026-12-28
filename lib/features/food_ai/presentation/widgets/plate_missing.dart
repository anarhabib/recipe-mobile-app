import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/core/widgets/wide_button.dart';
import 'package:nush/features/food_ai/presentation/widgets/quiet_note.dart';

/// Says which foods on the plate we don't have, so that nothing is swapped
/// for a similar one without the user knowing.
class PlateMissing extends StatelessWidget {
  const new({required this.names, required this.onContinue, super.key});

  final List<String> names;

  /// Opens the own meal page, where the user adds what they choose.
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap18,
      children: [
        RiseIn(
          order: 1,
          child: Text(texts.plateMissingTitle, style: AppTypography.h2),
        ),
        RiseIn(
          order: 2,
          child: Column(
            crossAxisAlignment: .start,
            children: [
              for (final name in names)
                Text(name, style: AppTypography.labelStrong),
            ],
          ),
        ),
        RiseIn(order: 3, child: QuietNote(texts.plateMissingNote)),
        RiseIn(
          order: 4,
          child: WideButton(
            label: texts.plateMissingContinue,
            onTap: onContinue,
          ),
        ),
      ],
    );
  }
}
