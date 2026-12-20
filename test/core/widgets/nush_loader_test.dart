import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/nush_loader.dart';
import 'package:mise/core/widgets/nush_logo.dart';

void main() {
  Future<void> pumpLoader(WidgetTester tester, {bool isLoading = true}) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Center(
          child: NushLoader(
            style: AppTypography.logoOpening,
            color: Colors.white,
            dotColor: Colors.orange,
            isLoading: isLoading,
          ),
        ),
      ),
    );
    await tester.pump();
  }

  /// How strong the second and the third dot are.
  List<double> dots(WidgetTester tester) {
    final text = tester.widget<Text>(
      find.descendant(
        of: find.byType(AnimatedOpacity),
        matching: find.byType(Text),
      ),
    );
    final spans = (text.textSpan! as TextSpan).children!.cast<TextSpan>();

    return [for (final span in spans) span.style!.color!.a];
  }

  testWidgets('the dots come one after another', (tester) async {
    await pumpLoader(tester);
    expect(dots(tester), [0, 0]);

    await tester.pump(AppDurations.loaderLoop * 0.47);
    expect(dots(tester), [1, 0]);

    await tester.pump(AppDurations.loaderLoop * 0.25);
    expect(dots(tester), [1, 1]);
  });

  testWidgets('the logo stays in the middle, and the end is still', (
    tester,
  ) async {
    await pumpLoader(tester);
    final place = tester.getCenter(find.byType(NushLogo));
    expect(place, tester.getCenter(find.byType(NushLoader)));

    await pumpLoader(tester, isLoading: false);
    await tester.pumpAndSettle();
    expect(tester.getCenter(find.byType(NushLogo)), place);
  });
}
