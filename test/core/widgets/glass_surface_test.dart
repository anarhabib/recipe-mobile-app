import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_theme.dart';
import 'package:nush/core/widgets/glass_surface.dart';

void main() {
  Future<void> pumpGlass(
    WidgetTester tester, {
    bool highContrast = false,
    Color? fill,
    bool dark = false,
  }) async {
    await tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(highContrast: highContrast),
        child: MaterialApp(
          theme: AppTheme.light,
          home: Center(
            child: GlassSurface(
              borderRadius: AppRadii.listCard,
              fill: fill,
              dark: dark,
              child: const SizedBox.square(dimension: 100),
            ),
          ),
        ),
      ),
    );
  }

  Color fillOf(WidgetTester tester) {
    final box = find.descendant(
      of: find.byType(GlassSurface),
      matching: find.byType(ColoredBox),
    );

    return tester.widget<ColoredBox>(box).color;
  }

  testWidgets('blurs what is behind it and shows its child', (tester) async {
    await pumpGlass(tester);

    expect(find.byType(BackdropFilter), findsOneWidget);
    expect(tester.getSize(find.byType(GlassSurface)), const Size(100, 100));
  });

  testWidgets('plain glass is the light surface at 55%', (tester) async {
    await pumpGlass(tester);

    expect(fillOf(tester).a, closeTo(AppGlass.lightFill, 0.01));
  });

  testWidgets('with high contrast it is nearly solid and does not blur', (
    tester,
  ) async {
    await pumpGlass(tester, highContrast: true);

    expect(find.byType(BackdropFilter), findsNothing);
    expect(fillOf(tester).a, closeTo(AppGlass.solidFill, 0.01));
  });

  testWidgets('clear glass stays clear with high contrast', (tester) async {
    await pumpGlass(
      tester,
      highContrast: true,
      fill: AppGlass.darkCircle.withValues(alpha: 0),
    );

    // The open tab's circle is clear so the white circle behind it shows.
    expect(fillOf(tester).a, 0);
  });

  testWidgets('dark glass turns dark, not white, with high contrast', (
    tester,
  ) async {
    await pumpGlass(tester, dark: true);
    expect(fillOf(tester).a, closeTo(AppGlass.darkFill, 0.01));

    // White text lies on it, so a nearly solid white fill would hide it.
    await pumpGlass(tester, dark: true, highContrast: true);
    expect(fillOf(tester).computeLuminance(), lessThan(0.1));
  });

  testWidgets('a tinted fill keeps its color', (tester) async {
    final olive = AppTheme.light.colorScheme.primary.withValues(alpha: 0.88);
    await pumpGlass(tester, fill: olive);

    expect(fillOf(tester), olive);
  });
}
