import 'package:material_ui/material_ui.dart';
import 'package:mise/core/errors/food_ai_problem.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/core/widgets/wide_button.dart';
import 'package:mise/features/food_ai/presentation/food_ai_texts.dart';
import 'package:mise/features/food_ai/presentation/widgets/quiet_button.dart';

/// What went wrong, what helps, and a way on without the AI.
class AiProblemView extends StatelessWidget {
  const new({
    required this.problem,
    required this.onRetry,
    this.manualLabel,
    this.onManual,
    super.key,
  });

  final FoodAiProblem problem;
  final VoidCallback onRetry;

  /// The button that does the same by hand, where the page has one.
  final String? manualLabel;
  final VoidCallback? onManual;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final canRetry = FoodAiTexts.canRetry(problem);
    final label = manualLabel;
    final onManual = this.onManual;

    return RiseIn(
      child: Column(
        crossAxisAlignment: .stretch,
        spacing: AppSpacing.gap18,
        children: [
          Semantics(
            header: true,
            liveRegion: true,
            child: Text(
              FoodAiTexts.title(texts, problem),
              style: AppTypography.headlineBold,
            ),
          ),
          Text(FoodAiTexts.text(texts, problem), style: AppTypography.body),
          if (canRetry) WideButton(label: texts.retry, onTap: onRetry),
          if (label != null && onManual != null)
            if (canRetry)
              QuietButton(label: label, onTap: onManual)
            else
              WideButton(label: label, onTap: onManual),
        ],
      ),
    );
  }
}
