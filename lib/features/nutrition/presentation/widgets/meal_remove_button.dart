import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_layout.dart';

/// The quiet cross at the end of a meal row, in a 48 px tap area.
class MealRemoveButton extends StatelessWidget {
  const new({required this.dish, required this.onTap, super.key});

  /// The dish's name, for screen readers.
  final String dish;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      semanticLabel: AppLocalizations.of(context).diaryRemoveMeal(dish),
      child: SizedBox.square(
        dimension: AppSpacing.tapTarget,
        child: Icon(
          Icons.close_rounded,
          size: DiaryLayout.removeIcon,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
