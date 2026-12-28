import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/core/widgets/wide_button.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_summary.dart';
import 'package:nush/features/nutrition/presentation/widgets/fix_result_button.dart';
import 'package:nush/features/nutrition/presentation/widgets/our_portion.dart';
import 'package:nush/features/nutrition/presentation/widgets/our_portion_card.dart';
import 'package:nush/features/nutrition/presentation/widgets/own_meal_lines.dart';
import 'package:nush/features/nutrition/presentation/widgets/photo_meal_numbers.dart';
import 'package:nush/features/nutrition/presentation/widgets/photo_meal_page.dart';
import 'package:nush/features/nutrition/presentation/widgets/photo_meal_title.dart';
import 'package:nush/features/recipes/domain/entities/recipe_ingredient.dart';

/// A meal judged from a photo, to correct and write into the diary.
/// Design: `docs/DESIGN.md`, "The result".
class PhotoMealView extends StatelessWidget {
  const new({
    required this.photo,
    required this.name,
    required this.summary,
    required this.grams,
    required this.ourPortion,
    required this.similar,
    required this.languageCode,
    required this.problem,
    required this.onBack,
    required this.onFix,
    required this.onPortion,
    required this.onAdd,
    required this.onChange,
    required this.onSwap,
    required this.onRemove,
    required this.onSave,
    super.key,
  });

  final Uint8List photo;
  final TextEditingController name;
  final OwnMealSummary summary;

  /// What the food on the plate weighs.
  final double grams;

  /// Null when the dish isn't one of ours.
  final OurPortion? ourPortion;

  /// See [OwnMealLines.similar].
  final Map<String, String> similar;
  final String languageCode;

  /// What is missing before saving, or null.
  final String? problem;
  final VoidCallback onBack;
  final VoidCallback onFix;
  final VoidCallback onPortion;
  final VoidCallback onAdd;
  final ValueChanged<RecipeIngredient> onChange;
  final ValueChanged<RecipeIngredient> onSwap;
  final ValueChanged<RecipeIngredient> onRemove;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final ourPortion = this.ourPortion;
    final problem = this.problem;

    return PhotoMealPage(
      photo: photo,
      onBack: onBack,
      footer: WideButton(label: texts.ownMealLog, onTap: onSave),
      children: [
        RiseIn(
          order: 1,
          child: PhotoMealTitle(controller: name, grams: grams),
        ),
        RiseIn(
          order: 2,
          child: PhotoMealNumbers(
            nutrition: summary.perServing,
            languageCode: languageCode,
          ),
        ),
        if (ourPortion != null)
          RiseIn(
            order: 3,
            child: OurPortionCard(portion: ourPortion, onTap: onPortion),
          ),
        RiseIn(order: 4, child: FixResultButton(onTap: onFix)),
        RiseIn(
          order: 5,
          child: OwnMealLines(
            summary: summary,
            languageCode: languageCode,
            onAdd: onAdd,
            onChange: onChange,
            onSwap: onSwap,
            onRemove: onRemove,
            similar: similar,
          ),
        ),
        if (problem != null)
          Text(
            problem,
            textAlign: .center,
            style: AppTypography.labelStrong.copyWith(
              color: Theme.of(context).colorScheme.error,
            ),
          ),
      ],
    );
  }
}
