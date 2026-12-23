import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/features/recipes/domain/entities/feedback_kind.dart';
import 'package:nush/features/recipes/domain/entities/recipe_feedback.dart';
import 'package:nush/features/recipes/domain/repositories/recipe_feedback_repository.dart';
import 'package:nush/features/recipes/presentation/widgets/feedback_button.dart';
import 'package:nush/features/recipes/presentation/widgets/feedback_sheet.dart';

import 'recipe_detail_test_helpers.dart';

/// Keeps what is sent, or refuses it while [isOffline].
class _FakeFeedback implements RecipeFeedbackRepository {
  final sent = <RecipeFeedback>[];
  bool isOffline = false;

  @override
  Future<Result<void>> send(RecipeFeedback feedback) async {
    if (isOffline) return const Err(NetworkFailure());

    sent.add(feedback);

    return const Ok(null);
  }
}

Future<void> _openSheet(WidgetTester tester) async {
  await tester.ensureVisible(find.byType(FeedbackButton));
  await tester.pumpAndSettle();
  await tester.tap(find.byType(FeedbackButton));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('feedback is sent with its kind and note', (tester) async {
    final feedback = _FakeFeedback();
    setScreen(tester, const Size(390, 844));
    await openRecipe(tester, feedback: feedback);
    await _openSheet(tester);

    await tester.tap(find.text('Miqdar səhvdir'));
    await tester.enterText(find.byType(TextField), 'Düyü çoxdur');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Göndər'));
    await tester.pumpAndSettle();

    expect(feedback.sent, [
      const RecipeFeedback(
        recipeId: 'shah-plov',
        kind: FeedbackKind.wrongAmount,
        languageCode: 'az',
        note: 'Düyü çoxdur',
      ),
    ]);
    expect(find.byType(FeedbackSheet), findsNothing);
    expect(find.textContaining('Təşəkkür edirik!'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });

  testWidgets('every choice stands in the middle of its chip', (tester) async {
    setScreen(tester, const Size(390, 844));
    await openRecipe(tester, feedback: _FakeFeedback());
    await _openSheet(tester);

    for (final label in ['Bəyəndim', 'Miqdar səhvdir', 'Başqa fikir']) {
      final text = find.text(label);
      final chip = find.ancestor(
        of: text,
        matching: find.byType(AnimatedContainer),
      );

      expect(
        tester.getCenter(text),
        offsetMoreOrLessEquals(tester.getCenter(chip.first), epsilon: 1),
      );
    }
  });

  testWidgets('nothing is sent until a kind is picked', (tester) async {
    final feedback = _FakeFeedback();
    setScreen(tester, const Size(390, 844));
    await openRecipe(tester, feedback: feedback);
    await _openSheet(tester);

    await tester.tap(find.text('Göndər'), warnIfMissed: false);
    await tester.pumpAndSettle();

    expect(feedback.sent, isEmpty);
    expect(find.byType(FeedbackSheet), findsOneWidget);
  });

  testWidgets('without internet the note stays, to be sent again', (
    tester,
  ) async {
    final feedback = _FakeFeedback()..isOffline = true;
    setScreen(tester, const Size(390, 844));
    await openRecipe(tester, feedback: feedback);
    await _openSheet(tester);

    await tester.tap(find.text('Başqa fikir'));
    await tester.enterText(find.byType(TextField), 'Çox dadlıdır');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Göndər'));
    await tester.pumpAndSettle();

    expect(find.text('Çox dadlıdır'), findsOneWidget);
    expect(find.textContaining('Rəy göndərilmədi'), findsOneWidget);

    feedback.isOffline = false;
    await tester.tap(find.text('Göndər'));
    await tester.pumpAndSettle();

    expect(feedback.sent, hasLength(1));
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });

  for (final language in ['az', 'ru', 'en']) {
    testWidgets('the sheet fits a small phone in $language', (tester) async {
      setScreen(tester, const Size(360, 640));
      await openRecipe(tester, language: language, feedback: _FakeFeedback());
      await _openSheet(tester);

      expect(find.byType(FeedbackSheet), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
