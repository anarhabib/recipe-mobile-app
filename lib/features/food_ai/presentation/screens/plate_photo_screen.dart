import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/features/food_ai/data/plate_asker.dart';
import 'package:mise/features/food_ai/domain/entities/plate_answer.dart';
import 'package:mise/features/food_ai/presentation/widgets/ai_photo_page.dart';
import 'package:mise/features/food_ai/presentation/widgets/plate_dish.dart';
import 'package:mise/features/food_ai/presentation/widgets/two_line_title.dart';
import 'package:mise/features/nutrition/data/meal_log_store.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal.dart';

/// Calories from a photo of a plate. One of our dishes is confirmed here;
/// anything else opens as a filled-in own meal, to correct and log.
/// Design: `design/screens/AiPhoto.dc.html`, screens 2 to 5.
class PlatePhotoScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<PlatePhotoScreen> createState() => _PlatePhotoScreenState();
}

class _PlatePhotoScreenState extends ConsumerState<PlatePhotoScreen> {
  void _close() {
    if (context.canPop()) return context.pop();

    context.goNamed(AppRoute.diary.name);
  }

  Future<Result<PlateAnswer>> _ask(Uint8List photo) async {
    final languageCode = ref.read(appLocaleProvider).languageCode;
    final result = await ref
        .read(plateAskerProvider)
        .ask(photo, languageCode: languageCode);

    if (result case Ok(value: PlateAnswer(recipe: null, :final meal))) {
      if (mounted) _openMeal(meal);
    }

    return result;
  }

  /// Takes this page's place, so Back goes to the Diary. Without [draft] the
  /// user puts the meal together by hand.
  void _openMeal([OwnMeal? draft]) {
    context.pushReplacementNamed(AppRoute.ownMeal.name, extra: draft);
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
      answerBuilder: (answer, _, _) => switch (answer.recipe) {
        final recipe? => PlateDish(
          recipe: recipe,
          portion: answer.portion,
          languageCode: languageCode,
          onLog: (portion) => _log(recipe.id, portion),
          onOther: () => _openMeal(answer.meal),
        ),
        // The own meal page is already opening.
        null => const SizedBox.shrink(),
      },
    );
  }
}
