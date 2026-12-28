import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/light_page.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/core/widgets/wide_button.dart';
import 'package:nush/features/food_ai/presentation/widgets/two_line_title.dart';
import 'package:nush/features/today/data/today_picks.dart';
import 'package:nush/features/today/presentation/widgets/today_list.dart';
import 'package:nush/features/today/presentation/widgets/want_dish_button.dart';

/// Three of our dishes for today, picked by rules. When none suits, the user
/// can ask for a dish.
class TodayPicksScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final picks = ref.watch(todaysPicksProvider);

    return LightPage(
      onBack: () {
        if (context.canPop()) return context.pop();

        context.goNamed(AppRoute.discover.name);
      },
      children: [
        RiseIn(
          child: TwoLineTitle(light: texts.todayLight, bold: texts.todayBold),
        ),
        ...switch (picks) {
          AsyncData(value: []) => [
            RiseIn(
              order: 1,
              child: Text(texts.todayEmpty, style: AppTypography.body),
            ),
            const RiseIn(order: 2, child: WantDishButton()),
          ],
          AsyncData(:final value) => [TodayList(recipes: value)],
          AsyncError() => [
            RiseIn(
              order: 1,
              child: Text(texts.todayFailed, style: AppTypography.body),
            ),
            RiseIn(
              order: 2,
              child: WideButton(
                label: texts.todayRetry,
                onTap: () => ref.invalidate(todaysPicksProvider),
              ),
            ),
          ],
          _ => const <Widget>[],
        },
      ],
    );
  }
}
