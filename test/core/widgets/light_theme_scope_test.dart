import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_theme.dart';
import 'package:nush/core/widgets/light_theme_scope.dart';

void main() {
  testWidgets('keeps the light theme inside dark mode', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: const LightThemeScope(child: Text('Plov')),
      ),
    );

    final context = tester.element(find.text('Plov'));

    expect(Theme.of(context).brightness, Brightness.light);
    expect(AppPalette.of(context), AppPalette.light);
  });
}
