import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/features/nutrition/presentation/widgets/own_meal_layout.dart';

/// Says which other ingredient of the meal this one is like.
class SimilarNote extends StatelessWidget {
  const new(this.name, {super.key});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.gap6,
      children: [
        const Icon(
          Icons.error_rounded,
          size: OwnMealLayout.noteIcon,
          color: AppColors.saffron,
        ),
        Flexible(
          child: Text(
            AppLocalizations.of(context).ownMealSimilarTo(name),
            style: AppTypography.caption,
          ),
        ),
      ],
    );
  }
}
