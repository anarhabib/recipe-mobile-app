import 'package:flutter_test/flutter_test.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/features/recipes/presentation/widgets/kitchen_list_row.dart';
import 'package:nush/features/recipes/presentation/widgets/section_button.dart';

import '../../../../app/many_kitchens_repository.dart';
import '../../../../app/open_app.dart';
import 'discover_test_helpers.dart';

/// Discover with the seed's kitchens and four more, ten or so in all.
Future<void> _openWithMany(WidgetTester tester) async {
  usePhone(tester);
  await openApp(
    tester,
    language: 'az',
    route: AppRoute.discover,
    recipes: ManyKitchensRepository(['Çin', 'Fransa', 'Hindistan', 'Peru']),
  );
  await openSections(tester);
}

Future<void> _openList(WidgetTester tester) async {
  await tester.ensureVisible(sectionTile('Hamısı'));
  await tester.pumpAndSettle();
  await tester.tap(sectionTile('Hamısı'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('many kitchens are shortened to a few and a list', (
    tester,
  ) async {
    await _openWithMany(tester);

    expect(sectionTile('Türkiyə'), findsOneWidget);
    expect(sectionTile('Peru'), findsNothing);
    await _openList(tester);

    final names = tester
        .widgetList<KitchenListRow>(find.byType(KitchenListRow))
        .map((row) => row.name)
        .toList();
    expect(names.take(4), ['Amerika', 'Azərbaycan', 'Çin', 'Fransa']);
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  });

  testWidgets('a kitchen picked in the list opens and gets a circle', (
    tester,
  ) async {
    await _openWithMany(tester);
    await _openList(tester);

    await tester.ensureVisible(find.text('Peru'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Peru'));
    await tester.pumpAndSettle();

    expect(find.byType(KitchenListRow), findsNothing);
    expect(
      find.descendant(
        of: find.byType(SectionButton),
        matching: find.text('Peru'),
      ),
      findsOneWidget,
    );
    await openSections(tester);
    expect(sectionTile('Peru'), findsOneWidget);
  });
}
