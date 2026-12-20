import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_action_button.dart';
import 'package:mise/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// "Add to plan" next to the log button: asks for a day and a meal of the
/// day (`design/screens/Planner.dc.html`, screen 3).
class PlanMealButton extends StatelessWidget {
  const new({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return RecipeActionButton(
      icon: Icons.event_outlined,
      label: AppLocalizations.of(context).recipePlan,
      fill: colors.surface.withValues(alpha: RecipeDetailLayout.howToFill),
      contentColor: colors.onSurface,
      tinted: false,
      onTap: onTap,
    );
  }
}
