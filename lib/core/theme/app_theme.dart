import 'package:material_ui/material_ui.dart';
import 'package:mise/core/layout/app_layout.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_dark_colors.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_typography.dart';

/// Builds Flutter's [ThemeData] from our tokens.
///
/// The getters run again on hot reload. Stored `static final` values would not.
abstract final class AppTheme {
  static ThemeData get light => _build(
    colors: _lightColors,
    background: AppColors.background,
    palette: AppPalette.light,
  );

  /// Dark mode (`design/screens/DarkMode.dc.html`). It follows the phone's
  /// setting.
  static ThemeData get dark => _build(
    colors: _darkColors,
    background: AppDarkColors.background,
    palette: AppPalette.dark,
  );

  static ThemeData _build({
    required ColorScheme colors,
    required Color background,
    required AppPalette palette,
  }) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: colors,
      scaffoldBackgroundColor: background,
      fontFamily: AppTypography.bodyFont,
      textTheme: _textTheme,
      extensions: [palette],
      // On a phone a sheet is narrower than this anyway.
      bottomSheetTheme: const BottomSheetThemeData(
        constraints: BoxConstraints(maxWidth: AppLayout.sheetMax),
      ),
    );
  }

  // `error` stays as Material made it: tomato is too light for error text.
  static ColorScheme get _lightColors =>
      ColorScheme.fromSeed(seedColor: AppColors.olive).copyWith(
        primary: AppColors.olive,
        onPrimary: AppColors.surface,
        primaryContainer: AppColors.oliveLight,
        onPrimaryContainer: AppColors.ink,
        secondary: AppColors.saffron,
        onSecondary: AppColors.ink,
        surface: AppColors.surface,
        onSurface: AppColors.ink,
        onSurfaceVariant: AppColors.muted,
        outline: AppColors.line,
        outlineVariant: AppColors.track,
        inverseSurface: AppColors.ink,
        onInverseSurface: AppColors.surface,
        inversePrimary: AppColors.oliveLight,
      );

  // Main buttons and selected chips turn light, with ink text. Olive is too
  // dark on the dark screen, so its light shade takes its place.
  static ColorScheme get _darkColors =>
      ColorScheme.fromSeed(
        seedColor: AppColors.olive,
        brightness: Brightness.dark,
      ).copyWith(
        primary: AppColors.oliveLight,
        onPrimary: AppColors.ink,
        primaryContainer: AppColors.olive,
        onPrimaryContainer: AppDarkColors.ink,
        secondary: AppColors.saffron,
        onSecondary: AppColors.ink,
        surface: AppDarkColors.surface,
        onSurface: AppDarkColors.ink,
        onSurfaceVariant: AppDarkColors.muted,
        outline: AppDarkColors.line,
        outlineVariant: AppDarkColors.track,
        inverseSurface: AppDarkColors.inverse,
        onInverseSurface: AppColors.ink,
        inversePrimary: AppColors.olive,
      );

  static const _textTheme = TextTheme(
    displayLarge: AppTypography.hero,
    headlineMedium: AppTypography.h1,
    titleLarge: AppTypography.cardTitle,
    titleMedium: AppTypography.h2,
    bodyLarge: AppTypography.body,
    bodyMedium: AppTypography.body,
    bodySmall: AppTypography.caption,
    labelLarge: AppTypography.labelStrong,
    labelMedium: AppTypography.label,
    labelSmall: AppTypography.captionSmall,
  );
}
