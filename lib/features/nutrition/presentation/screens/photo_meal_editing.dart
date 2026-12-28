import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/features/food_ai/data/plate_asker.dart';
import 'package:nush/features/food_ai/presentation/widgets/fix_result_sheet.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal_line.dart';
import 'package:nush/features/nutrition/domain/entities/photo_draft.dart';
import 'package:nush/features/nutrition/domain/services/own_meal_calculator.dart';
import 'package:nush/features/nutrition/domain/services/own_meal_edits.dart';
import 'package:nush/features/nutrition/domain/services/photo_portion.dart';
import 'package:nush/features/nutrition/domain/services/similar_ingredients.dart';
import 'package:nush/features/nutrition/presentation/screens/meal_line_editing.dart';
import 'package:nush/features/nutrition/presentation/widgets/our_portion.dart';
import 'package:nush/features/nutrition/presentation/widgets/photo_meal_view.dart';
import 'package:nush/features/recipes/domain/entities/ingredient.dart';

/// The part of the meal screen for a meal judged from a photo.
mixin PhotoMealEditing<T extends ConsumerStatefulWidget>
    on ConsumerState<T>, MealLineEditing<T> {
  /// The photo's answer, replaced when the user has it corrected.
  PhotoDraft? get draft;
  set draft(PhotoDraft? value);
  TextEditingController get name;

  /// Problems are named only after the first try.
  bool get showsProblem;
  void close();
  Future<void> save();

  /// The lines judged from the photo, kept while our serving is shown.
  List<OwnMealLine>? _photoLines;

  /// Puts our amounts in, with what only our recipe has, or takes them back.
  void _switchPortion(PhotoDraft draft) {
    setState(() {
      final photoLines = _photoLines;
      _photoLines = photoLines == null ? meal.lines : null;
      meal = photoLines == null
          ? OwnMealEdits.withAmountsOf(meal, draft.ourLines)
          : meal.copyWith(lines: photoLines);
    });
  }

  Future<void> _fix(PhotoDraft draft) async {
    final answer = await showFixResultSheet(
      context,
      photo: draft.photo,
      lines: meal.lines,
    );
    if (answer == null || !mounted) return;

    setState(() {
      this.draft = PlateAsker.draftOf(answer, draft.photo);
      _photoLines = null;
      meal = answer.meal;
      name.text = answer.meal.name;
    });
    if (answer.missing.isEmpty) return;

    final texts = AppLocalizations.of(context);
    AppToast.show(
      context,
      title: texts.plateMissingTitle,
      message: answer.missing.join(', '),
    );
  }

  /// Our dish exactly as we cook it is logged as that recipe.
  String? get unchangedRecipeId {
    final draft = this.draft;
    final isOurs =
        draft != null && setEquals(meal.lines.toSet(), draft.ourLines.toSet());

    return isOurs && meal.servings == 1 ? draft.recipeId : null;
  }

  Widget photoView(
    PhotoDraft draft,
    Map<String, Ingredient> byId,
    String languageCode,
  ) {
    final texts = AppLocalizations.of(context);

    return PhotoMealView(
      photo: draft.photo,
      name: name,
      summary: OwnMealCalculator.summarize(meal, byId),
      grams: PhotoPortion.grams(meal.lines, byId),
      ourPortion: _ourPortion(draft, byId),
      similar: _similar(draft),
      languageCode: languageCode,
      problem: showsProblem && !OwnMealEdits.canSave(meal)
          ? texts.ownMealProblem
          : null,
      onBack: close,
      onFix: () => unawaited(_fix(draft)),
      onPortion: () => _switchPortion(draft),
      onAdd: () => addIngredient(languageCode),
      onChange: (line) => askAmount(line.ingredient, line.amount, languageCode),
      onSwap: (line) => unawaited(swap(line)),
      onRemove: remove,
      onSave: () => unawaited(save()),
    );
  }

  /// Only our serving can put two similar foods side by side.
  Map<String, String> _similar(PhotoDraft draft) {
    final photo = _photoLines;
    if (photo == null) return const {};

    return SimilarIngredients.between(
      meal.lines,
      photo: photo,
      ours: draft.ourLines,
    );
  }

  OurPortion? _ourPortion(PhotoDraft draft, Map<String, Ingredient> byId) {
    if (draft.ourLines.isEmpty) return null;

    final ours = OwnMeal(id: meal.id, name: '', lines: draft.ourLines);

    return OurPortion(
      grams: PhotoPortion.grams(draft.ourLines, byId),
      nutrition: OwnMealCalculator.summarize(ours, byId).perServing,
      isUsed: _photoLines != null,
    );
  }
}
