import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/light_page.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/nutrition/data/daily_goals_store.dart';
import 'package:mise/features/nutrition/domain/entities/nutrient.dart';
import 'package:mise/features/nutrition/presentation/widgets/food_jokes_row.dart';
import 'package:mise/features/nutrition/presentation/widgets/goal_notices_row.dart';
import 'package:mise/features/nutrition/presentation/widgets/goal_row.dart';
import 'package:mise/features/nutrition/presentation/widgets/goals_button.dart';
import 'package:mise/features/nutrition/presentation/widgets/goals_header.dart';
import 'package:mise/features/nutrition/presentation/widgets/goals_link.dart';

/// The user's goals for a day. Opened from Profile.
class GoalsScreen extends ConsumerWidget {
  const new({super.key});

  // Opened from a link there is nothing to go back to, so Profile opens.
  static void _goBack(BuildContext context) {
    if (context.canPop()) return context.pop();

    context.goNamed(AppRoute.profile.name);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final isStandard = ref.watch(
      dailyGoalsStoreProvider.select((goals) => goals.isStandard),
    );

    return LightPage(
      onBack: () => _goBack(context),
      children: [
        RiseIn(
          child: GoalsHeader(title: texts.goals, text: texts.goalsIntro),
        ),
        RiseIn(
          order: 1,
          child: GoalsButton(
            label: texts.goalsCalculate,
            onTap: () => unawaited(context.pushNamed(AppRoute.body.name)),
          ),
        ),
        const _GoalRows(),
        if (!isStandard) const RiseIn(child: GoalNoticesRow()),
        if (!isStandard) const RiseIn(child: FoodJokesRow()),
        if (!isStandard)
          RiseIn(
            child: GoalsLink(
              label: texts.goalsReset,
              onTap: ref.read(dailyGoalsStoreProvider.notifier).reset,
            ),
          ),
      ],
    );
  }
}

class _GoalRows extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goals = ref.watch(dailyGoalsStoreProvider);
    final store = ref.read(dailyGoalsStoreProvider.notifier);
    final languageCode = ref.watch(appLocaleProvider).languageCode;

    return Column(
      spacing: AppSpacing.gap10,
      children: [
        for (final nutrient in Nutrient.values)
          RiseIn(
            order: nutrient.index + 2,
            child: GoalRow(
              nutrient: nutrient,
              goal: goals.of(nutrient),
              languageCode: languageCode,
              onLess: goals.canLower(nutrient)
                  ? () => store.lower(nutrient)
                  : null,
              onMore: goals.canRaise(nutrient)
                  ? () => store.raise(nutrient)
                  : null,
            ),
          ),
      ],
    );
  }
}
