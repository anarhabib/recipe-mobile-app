import 'package:flutter_test/flutter_test.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/features/profile/presentation/widgets/food_preferences_row.dart';
import 'package:nush/features/recipes/presentation/screens/food_preferences_screen.dart';
import 'package:nush/features/recipes/presentation/widgets/section_sheet.dart';

import '../../../../app/open_app.dart';
import 'discover_test_helpers.dart';

void main() {
  testWidgets('the sheet of Discover opens the food choices', (tester) async {
    await openDiscover(tester);
    await openSections(tester);

    await tester.tap(find.byType(FoodPreferencesRow));
    await tester.pumpAndSettle();

    expect(find.byType(FoodPreferencesScreen), findsOneWidget);
    expect(find.byType(SectionSheet), findsNothing);
  });

  testWidgets('a kitchen left out is gone from Discover', (tester) async {
    await openDiscover(tester);
    await openSections(tester);
    await tester.tap(find.byType(FoodPreferencesRow));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('İtaliya'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('İtaliya'));
    await tester.pumpAndSettle();
    expect(find.text('İtaliya  ✕'), findsOneWidget);

    goTo(tester, AppRoute.discover);
    await tester.pumpAndSettle();
    await openSections(tester);

    expect(sectionTile('İtaliya'), findsNothing);
    expect(sectionTile('Türkiyə'), findsOneWidget);
  });
}
