import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/add_line_button.dart';
import 'package:nush/core/widgets/section_title.dart';
import 'package:nush/core/widgets/swipe_to_remove.dart';
import 'package:nush/features/own_recipes/domain/entities/own_step.dart';
import 'package:nush/features/own_recipes/domain/services/own_recipe_edits.dart';
import 'package:nush/features/own_recipes/presentation/widgets/own_step_row.dart';

/// The recipe's steps in cooking order, each removed with a swipe to the
/// left, and the button that adds one.
class OwnRecipeSteps extends StatelessWidget {
  const new({
    required this.steps,
    required this.onAdd,
    required this.onChange,
    required this.onRemove,
    required this.onMove,
    super.key,
  });

  final List<OwnStep> steps;
  final VoidCallback onAdd;
  final ValueChanged<int> onChange;
  final ValueChanged<int> onRemove;
  final void Function(int from, int to) onMove;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Padding(
          padding: const .only(bottom: AppSpacing.gap10),
          child: SectionTitle(texts.ownRecipeSteps),
        ),
        ReorderableList(
          // As long as its steps: the page scrolls, not the list.
          shrinkWrap: true,
          primary: false,
          padding: .zero,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: steps.length,
          onReorderItem: onMove,
          itemBuilder: (context, index) => SwipeToRemove(
            // Two steps may have the same words.
            key: ObjectKey(steps[index]),
            semanticLabel: texts.ownRecipeRemoveStep(index + 1),
            onRemove: () => onRemove(index),
            gapBelow: AppSpacing.gap8,
            child: OwnStepRow(
              step: steps[index],
              index: index,
              onTap: () => onChange(index),
            ),
          ),
        ),
        if (steps.length < OwnRecipeEdits.maxSteps)
          AddLineButton(label: texts.ownRecipeAddStep, onTap: onAdd),
      ],
    );
  }
}
