import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/storage/memory_local_store.dart';
import 'package:nush/core/storage/store_key.dart';
import 'package:nush/features/basket/presentation/widgets/basket_item_row.dart';
import 'package:nush/features/basket/presentation/widgets/plan_to_basket_card.dart';
import 'package:nush/features/nutrition/data/dtos/meal_log_dto.dart';
import 'package:nush/features/nutrition/domain/entities/meal_dish.dart';
import 'package:nush/features/nutrition/domain/entities/meal_log.dart';
import 'package:nush/features/nutrition/domain/entities/meal_slot.dart';

import '../../../../app/open_app.dart';

// A Friday.
final _today = DateTime(2026, 12, 18);

void main() {
  testWidgets("the plan's dishes go into the basket with one tap", (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final plan = MealLog(
      date: DateTime(2026, 12, 19),
      slot: MealSlot.breakfast,
      dish: const MealDish.recipe('menemen'),
    );
    final phone = MemoryLocalStore({
      StoreKey.mealPlan: jsonEncode([MealLogDto.fromEntity(plan)]),
    });

    await openApp(
      tester,
      language: 'az',
      route: AppRoute.basket,
      clock: () => _today,
      store: phone,
    );
    // Eggs, tomato, green pepper, olive oil, salt and pul biber.
    expect(find.text('1 yemək · 6 məhsul lazımdır'), findsOneWidget);

    await tester.tap(find.text('Səbətə at'));
    await tester.pumpAndSettle();

    expect(find.byType(PlanToBasketCard), findsNothing);
    expect(find.byType(BasketItemRow), findsNWidgets(6));
  });
}
