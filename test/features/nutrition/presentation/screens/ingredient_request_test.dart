import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/nutrition/domain/repositories/ingredient_request_repository.dart';
import 'package:mise/features/nutrition/presentation/widgets/ingredient_request_sheet.dart';

import '../../../../app/open_app.dart';
import '../../../recipes/presentation/screens/recipe_detail_test_helpers.dart';

/// Keeps the names that are sent, or refuses them while [isOffline].
class _FakeRequests implements IngredientRequestRepository {
  final sent = <(String, String)>[];
  bool isOffline = false;

  @override
  Future<Result<void>> send(String name, {required String languageCode}) async {
    if (isOffline) return const Err(NetworkFailure());

    sent.add((name, languageCode));

    return const Ok(null);
  }
}

Future<void> _tapText(WidgetTester tester, String text) async {
  await tester.tap(find.text(text));
  await tester.pumpAndSettle();
}

/// Searches the ingredients of an own meal for something we don't have.
Future<void> _searchMissing(
  WidgetTester tester,
  _FakeRequests requests, {
  Size size = const Size(390, 844),
  String? language,
}) async {
  setScreen(tester, size);
  await openApp(
    tester,
    route: AppRoute.ownMeal,
    language: language,
    ingredientRequests: requests,
  );
  final add = find.text(switch (language) {
    'ru' => 'Добавить ингредиент',
    'en' => 'Add an ingredient',
    _ => 'İnqrediyent əlavə et',
  });
  await tester.ensureVisible(add);
  await tester.tap(add);
  await tester.pumpAndSettle();
  await tester.enterText(find.byType(TextField).last, 'Zəncəfil şirəsi');
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('a missing ingredient is sent by its name', (tester) async {
    final requests = _FakeRequests();
    await _searchMissing(tester, requests);

    await _tapText(tester, 'Siyahıda yoxdur?');
    await _tapText(tester, 'Göndər');

    expect(requests.sent, [('Zəncəfil şirəsi', 'az')]);
    expect(find.byType(IngredientRequestSheet), findsNothing);
    expect(find.textContaining('Təşəkkür edirik!'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });

  testWidgets('without internet the name stays, to be sent again', (
    tester,
  ) async {
    final requests = _FakeRequests()..isOffline = true;
    await _searchMissing(tester, requests);

    await _tapText(tester, 'Siyahıda yoxdur?');
    await _tapText(tester, 'Göndər');

    expect(find.byType(IngredientRequestSheet), findsOneWidget);
    expect(find.textContaining('Ad göndərilmədi'), findsOneWidget);

    requests.isOffline = false;
    await _tapText(tester, 'Göndər');

    expect(requests.sent, hasLength(1));
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });

  for (final (language, link) in [
    ('az', 'Siyahıda yoxdur?'),
    ('ru', 'Нет в списке?'),
    ('en', 'Not in the list?'),
  ]) {
    testWidgets('the sheet fits a small phone in $language', (tester) async {
      await _searchMissing(
        tester,
        _FakeRequests(),
        size: const Size(360, 640),
        language: language,
      );
      await _tapText(tester, link);

      expect(find.byType(IngredientRequestSheet), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
