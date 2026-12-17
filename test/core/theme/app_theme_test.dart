import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_theme.dart';
import 'package:mise/core/theme/app_typography.dart';

void main() {
  test('light theme uses our colors', () {
    final theme = AppTheme.light;

    expect(theme.scaffoldBackgroundColor, AppColors.background);
    expect(theme.colorScheme.primary, AppColors.olive);
    expect(theme.colorScheme.onSurface, AppColors.ink);
  });

  testWidgets('plain text is Inter in ink', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const Scaffold(body: Text('Plov')),
      ),
    );

    final context = tester.element(find.text('Plov'));
    final style = DefaultTextStyle.of(context).style;

    expect(style.fontFamily, AppTypography.bodyFont);
    expect(style.fontSize, AppTypography.body.fontSize);
    expect(style.color, AppColors.ink);
  });

  testWidgets('AppPalette.of reads the palette from the theme', (tester) async {
    final custom = AppPalette.light.copyWith(saffron: AppColors.ink);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light.copyWith(extensions: [custom]),
        home: const Scaffold(body: Text('Plov')),
      ),
    );

    final context = tester.element(find.text('Plov'));

    expect(AppPalette.of(context).saffron, AppColors.ink);
  });

  test('palette blends between two themes', () {
    final other = AppPalette.light.copyWith(saffron: AppColors.ink);

    expect(AppPalette.light.lerp(other, 0).saffron, AppColors.saffron);
    expect(AppPalette.light.lerp(other, 1).saffron, AppColors.ink);
    expect(AppPalette.light.lerp(null, 0.5), AppPalette.light);
  });
}
