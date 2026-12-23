import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/features/basket/presentation/widgets/basket_item_row.dart';
import 'package:nush/features/basket/presentation/widgets/own_item_field.dart';
import 'package:nush/features/basket/presentation/widgets/own_item_row.dart';

import '../../../../app/open_app.dart';
import '../../../../app/swipe_away.dart';
import '../../example_basket.dart';

Future<void> _openBasket(WidgetTester tester) async {
  tester.view
    ..physicalSize = const Size(390, 844)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await openApp(tester, route: AppRoute.basket, basket: const ExampleBasket());
}

Future<void> _addOwn(WidgetTester tester, String text) async {
  final input = find.descendant(
    of: find.byType(OwnItemField),
    matching: find.byType(TextField),
  );
  await tester.enterText(input, text);
  await tester.testTextInput.receiveAction(TextInputAction.done);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('a swipe removes an ingredient of a recipe', (tester) async {
    await _openBasket(tester);
    await swipeAway(tester, find.byType(BasketItemRow));

    expect(find.byType(BasketItemRow), findsNWidgets(9));
    expect(find.text('Basmati düyüsü'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the whole basket is cleared only after a yes', (tester) async {
    await _openBasket(tester);
    await _addOwn(tester, 'çörək');

    await tester.tap(find.byKey(const ValueKey('clear')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ləğv et'));
    await tester.pumpAndSettle();
    expect(find.byType(BasketItemRow), findsNWidgets(10));

    await tester.tap(find.byKey(const ValueKey('clear')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Səbəti təmizlə'));
    await tester.pumpAndSettle();

    expect(find.byType(BasketItemRow), findsNothing);
    expect(find.byType(OwnItemRow), findsNothing);
    expect(find.byKey(const ValueKey('clear')), findsNothing);
    expect(find.text('Səbətin hələ boşdur.'), findsOneWidget);
  });
}
