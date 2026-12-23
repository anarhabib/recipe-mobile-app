import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/numbers_card.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/core/widgets/wide_button.dart';
import 'package:nush/features/food_ai/data/pantry_idea.dart';
import 'package:nush/features/food_ai/presentation/widgets/idea_card.dart';
import 'package:nush/features/food_ai/presentation/widgets/idea_line_row.dart';
import 'package:nush/features/food_ai/presentation/widgets/quiet_button.dart';
import 'package:nush/features/food_ai/presentation/widgets/quiet_note.dart';

/// The AI's idea: its name, our numbers for it, what goes in and how to
/// cook it.
class IdeaView extends StatelessWidget {
  const new({
    required this.idea,
    required this.atHomeIds,
    required this.languageCode,
    required this.onSave,
    required this.onAnother,
    super.key,
  });

  final IdeaMeal idea;
  final Set<String> atHomeIds;
  final String languageCode;
  final VoidCallback onSave;
  final VoidCallback onAnother;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final summary = idea.summary;
    final servings = summary.meal.servings;

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap18,
      children: [
        RiseIn(
          order: 1,
          child: Text(summary.meal.name, style: AppTypography.h2),
        ),
        RiseIn(
          order: 2,
          child: NumbersCard(
            nutrition: summary.perServing,
            isApproximate: summary.isApproximate,
            caption: texts.ownMealKcalServing,
            languageCode: languageCode,
          ),
        ),
        RiseIn(
          order: 3,
          child: IdeaCard(
            title: texts.ideaIngredients(servings),
            rows: [
              for (final line in summary.lines)
                IdeaLineRow(
                  line: line,
                  isAtHome: atHomeIds.contains(line.ingredient.id),
                  languageCode: languageCode,
                ),
            ],
          ),
        ),
        RiseIn(
          order: 4,
          child: IdeaCard(
            title: texts.ideaSteps,
            rows: [
              for (final (index, step) in idea.steps.indexed)
                Text('${index + 1}. $step', style: AppTypography.body),
            ],
          ),
        ),
        QuietNote(texts.ideaNote),
        WideButton(label: texts.ideaSave, onTap: onSave),
        QuietButton(label: texts.ideaAnother, onTap: onAnother),
      ],
    );
  }
}
