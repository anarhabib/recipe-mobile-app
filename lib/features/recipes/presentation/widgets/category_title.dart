import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/l10n/recipe_labels.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/core/widgets/section_title.dart';
import 'package:mise/features/recipes/presentation/providers/discover_state.dart';

/// The picked category over the deck, with a "See all" button.
class CategoryTitle extends StatelessWidget {
  const new({required this.title, required this.onSeeAll, super.key});

  final String title;
  final VoidCallback onSeeAll;

  /// What [state] shows: a category such as "Bowls", or the picked kitchen.
  static String textOf(
    AppLocalizations texts,
    DiscoverState state,
    String languageCode,
  ) {
    final kitchen = state.category == .kitchens ? state.selectedKitchen : null;
    if (kitchen == null) {
      return RecipeLabels.mealCategory(texts, state.category);
    }

    return texts.discoverCardKitchen(kitchen.name.resolve(languageCode));
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.gap12,
      children: [
        Expanded(child: SectionTitle(title)),
        Pressable(
          onTap: onSeeAll,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
            child: Row(
              mainAxisSize: .min,
              children: [
                Text(
                  AppLocalizations.of(context).seeAll,
                  style: AppTypography.labelStrong,
                ),
                const Icon(Icons.chevron_right_rounded),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
