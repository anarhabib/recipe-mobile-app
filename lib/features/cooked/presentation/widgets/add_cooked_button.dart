import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_action_button.dart';
import 'package:nush/features/recipes/presentation/widgets/recipe_detail_layout.dart';

/// "I cooked it too", as wide as the sheet, so either thumb reaches it. It
/// looks like the feedback button under it.
class AddCookedButton extends StatelessWidget {
  const new({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return RecipeActionButton(
      icon: Icons.add_a_photo_outlined,
      label: AppLocalizations.of(context).cookedMe,
      fill: colors.surface.withValues(alpha: RecipeDetailLayout.howToFill),
      contentColor: colors.onSurface,
      tinted: false,
      onTap: onTap,
    );
  }
}
