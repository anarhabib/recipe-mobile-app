import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/food_ai_problem.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/core/widgets/light_page.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/food_ai/data/pantry_idea.dart';
import 'package:mise/features/food_ai/presentation/widgets/ai_looking.dart';
import 'package:mise/features/food_ai/presentation/widgets/ai_problem_view.dart';
import 'package:mise/features/food_ai/presentation/widgets/idea_view.dart';
import 'package:mise/features/food_ai/presentation/widgets/two_line_title.dart';
import 'package:mise/features/nutrition/data/own_meals.dart';
import 'package:mise/features/nutrition/domain/entities/own_meal.dart';
import 'package:mise/features/pantry/data/pantry_store.dart';

/// A meal the AI thinks up from what is at home. Saving puts it into the
/// user's own meals.
/// Design: `design/screens/AiPhoto.dc.html`, screen 7.
class PantryIdeaScreen extends ConsumerWidget {
  const new({super.key});

  static void _close(BuildContext context) {
    if (context.canPop()) return context.pop();

    context.goNamed(AppRoute.discover.name);
  }

  static void _save(BuildContext context, WidgetRef ref, OwnMeal meal) {
    final texts = AppLocalizations.of(context);
    ref.read(ownMealsProvider.notifier).save(meal);
    AppToast.show(
      context,
      title: texts.ideaSavedTitle,
      message: texts.ideaSavedText(meal.name),
    );
    _close(context);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final idea = ref.watch(pantryIdeaProvider);
    void askAgain() => ref.invalidate(pantryIdeaProvider);

    return LightPage(
      onBack: () => _close(context),
      children: [
        if (idea.isLoading) ...[
          _title(texts),
          RiseIn(order: 1, child: AiLooking(text: texts.ideaLooking)),
        ] else
          ...switch (idea) {
            AsyncData(:final value) => [
              _title(texts),
              IdeaView(
                idea: value,
                atHomeIds: ref.watch(pantryStoreProvider),
                languageCode: ref.watch(appLocaleProvider).languageCode,
                onSave: () => _save(context, ref, value.summary.meal),
                onAnother: askAgain,
              ),
            ],
            AsyncError(:final error) => [
              AiProblemView(problem: _problemOf(error), onRetry: askAgain),
            ],
            _ => const <Widget>[],
          },
      ],
    );
  }

  static Widget _title(AppLocalizations texts) {
    return RiseIn(
      child: TwoLineTitle(light: texts.ideaLight, bold: texts.ideaBold),
    );
  }

  static FoodAiProblem _problemOf(Object error) {
    return error is Failure ? FoodAiProblem.of(error) : FoodAiProblem.busy;
  }
}
