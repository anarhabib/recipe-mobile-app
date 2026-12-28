import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/features/food_ai/data/plate_asker.dart';
import 'package:nush/features/food_ai/domain/entities/plate_answer.dart';
import 'package:nush/features/food_ai/presentation/widgets/ai_photo_page.dart';
import 'package:nush/features/food_ai/presentation/widgets/plate_dish.dart';
import 'package:nush/features/food_ai/presentation/widgets/plate_missing.dart';
import 'package:nush/features/food_ai/presentation/widgets/two_line_title.dart';
import 'package:nush/features/nutrition/data/meal_log_store.dart';
import 'package:nush/features/nutrition/domain/entities/own_meal.dart';

/// Calories from a photo of a plate. One of our dishes is confirmed here;
/// anything else opens as a filled-in own meal, to correct and log.
/// Design: `design/screens/AiPhoto.dc.html`, screens 2 to 5.
class PlatePhotoScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<PlatePhotoScreen> createState() => _PlatePhotoScreenState();
}

class _PlatePhotoScreenState extends ConsumerState<PlatePhotoScreen> {
  /// The answer whose dish the user said no to.
  PlateAnswer? _notTheDish;

  void _close() {
    if (context.canPop()) return context.pop();

    context.goNamed(AppRoute.diary.name);
  }

  Future<Result<PlateAnswer>> _ask(Uint8List photo) async {
    final languageCode = ref.read(appLocaleProvider).languageCode;
    final result = await ref
        .read(plateAskerProvider)
        .ask(photo, languageCode: languageCode);

    // With a food we don't have, the user reads about it here first.
    if (result case Ok(
      value: PlateAnswer(recipe: null, :final meal, missing: []),
    )) {
      if (mounted) _openMeal(meal);
    }

    return result;
  }

  /// Takes this page's place, so Back goes to the Diary. Without [draft] the
  /// user puts the meal together by hand.
  void _openMeal([OwnMeal? draft]) {
    context.pushReplacementNamed(AppRoute.ownMeal.name, extra: draft);
  }

  void _reject(PlateAnswer answer) {
    if (answer.missing.isEmpty) return _openMeal(answer.meal);

    setState(() => _notTheDish = answer);
  }

  Widget _answer(PlateAnswer answer, String languageCode) {
    final recipe = answer.recipe;
    if (recipe != null && answer != _notTheDish) {
      return PlateDish(
        recipe: recipe,
        portion: answer.portion,
        languageCode: languageCode,
        onLog: (portion) => _log(recipe.id, portion),
        onOther: () => _reject(answer),
      );
    }
    // The own meal page is already opening.
    if (answer.missing.isEmpty) return const SizedBox.shrink();

    return PlateMissing(
      names: answer.missing,
      onContinue: () => _openMeal(answer.meal),
    );
  }

  void _log(String recipeId, double portion) {
    unawaited(
      ref
          .read(mealLogStoreProvider.notifier)
          .logNow(recipeId, servings: portion),
    );
    _close();
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final languageCode = ref.watch(appLocaleProvider).languageCode;
    // Kept while the page is open, because the answer needs it.
    ref.watch(plateAskerProvider);

    return AiPhotoPage<PlateAnswer>(
      title: TwoLineTitle(
        light: texts.platePhotoLight,
        bold: texts.platePhotoBold,
      ),
      hints: [
        texts.platePhotoHintWhole,
        texts.platePhotoHintGuess,
        texts.platePhotoHintKcal,
      ],
      lookingText: texts.platePhotoLooking,
      ask: _ask,
      onBack: _close,
      manualLabel: texts.platePhotoManual,
      onManual: _openMeal,
      answerBuilder: (answer, _, _) => _answer(answer, languageCode),
    );
  }
}
