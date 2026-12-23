import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/at_home_chip.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';

/// The ingredients on a photo as chips. A tap ticks or unticks one.
class FridgeChips extends StatelessWidget {
  const new({
    required this.ingredients,
    required this.picked,
    required this.languageCode,
    required this.onToggle,
    super.key,
  });

  final List<Ingredient> ingredients;
  final Set<String> picked;
  final String languageCode;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.gap8,
      runSpacing: AppSpacing.gap6,
      children: [
        for (final ingredient in ingredients)
          AtHomeChip(
            key: ValueKey(ingredient.id),
            name: ingredient.name.resolve(languageCode),
            icon: ingredient.icon,
            color: Color(ingredient.color),
            isAtHome: picked.contains(ingredient.id),
            onTap: () => onToggle(ingredient.id),
          ),
      ],
    );
  }
}
