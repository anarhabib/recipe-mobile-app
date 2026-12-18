import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_typography.dart';

/// Builds Flutter's [ThemeData] from our tokens.
///
/// The getters run again on hot reload. Stored `static final` values would not.
abstract final class AppTheme {
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: _lightColors,
    scaffoldBackgroundColor: AppColors.background,
    fontFamily: AppTypography.bodyFont,
    textTheme: _textTheme,
    extensions: const [AppPalette.light],
  );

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
