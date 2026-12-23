import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_colors.dart';
import 'package:nush/core/theme/app_dark_colors.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_theme.dart';
import 'package:nush/core/theme/app_typography.dart';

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

  test('dark theme turns the screen dark and main buttons light', () {
    final theme = AppTheme.dark;
    final colors = theme.colorScheme;

    expect(theme.brightness, Brightness.dark);
    expect(theme.scaffoldBackgroundColor, AppDarkColors.background);
    expect(colors.onSurface, AppDarkColors.ink);
    expect(colors.inverseSurface, AppDarkColors.inverse);
    expect(colors.onInverseSurface, AppColors.ink);
    expect(theme.extension<AppPalette>(), AppPalette.dark);
  });

  test('dark text keeps 4.5:1 on the dark screen', () {
    const screen = AppDarkColors.background;

    for (final text in [
      AppDarkColors.ink,
      AppDarkColors.muted,
      AppColors.oliveLight,
      AppColors.tomatoOnDark,
    ]) {
      expect(_contrast(text, screen), greaterThanOrEqualTo(4.5));
    }
  });

  testWidgets('the app follows the phone into dark mode', (tester) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        home: const Scaffold(body: Text('Plov')),
      ),
    );

    final context = tester.element(find.text('Plov'));

    expect(DefaultTextStyle.of(context).style.color, AppDarkColors.ink);
    expect(AppPalette.of(context).meshBase, AppDarkColors.background);
  });
}

double _contrast(Color first, Color second) {
  final lighter = first.computeLuminance() > second.computeLuminance()
      ? first
      : second;
  final darker = identical(lighter, first) ? second : first;

  return (lighter.computeLuminance() + 0.05) /
      (darker.computeLuminance() + 0.05);
}
