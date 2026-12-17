import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_colors.dart';

/// Our colors that Material's `ColorScheme` has no place for.
///
/// Read them with `AppPalette.of(context)`. Dark mode (Phase 6) will add a
/// second set of values here.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const new({
    required this.oliveLight,
    required this.oliveTint,
    required this.track,
    required this.saffron,
    required this.tomato,
    required this.darkSurface,
    required this.darkTrack,
  });

  static const light = AppPalette(
    oliveLight: AppColors.oliveLight,
    oliveTint: AppColors.oliveTint,
    track: AppColors.track,
    saffron: AppColors.saffron,
    tomato: AppColors.tomato,
    darkSurface: AppColors.darkSurface,
    darkTrack: AppColors.darkTrack,
  );

  final Color oliveLight;
  final Color oliveTint;
  final Color track;
  final Color saffron;
  final Color tomato;
  final Color darkSurface;
  final Color darkTrack;

  static AppPalette of(BuildContext context) {
    return Theme.of(context).extension<AppPalette>() ?? light;
  }

  @override
  AppPalette copyWith({
    Color? oliveLight,
    Color? oliveTint,
    Color? track,
    Color? saffron,
    Color? tomato,
    Color? darkSurface,
    Color? darkTrack,
  }) {
    return AppPalette(
      oliveLight: oliveLight ?? this.oliveLight,
      oliveTint: oliveTint ?? this.oliveTint,
      track: track ?? this.track,
      saffron: saffron ?? this.saffron,
      tomato: tomato ?? this.tomato,
      darkSurface: darkSurface ?? this.darkSurface,
      darkTrack: darkTrack ?? this.darkTrack,
    );
  }

  @override
  AppPalette lerp(AppPalette? other, double t) {
    if (other == null) return this;

    Color mix(Color from, Color to) => Color.lerp(from, to, t) ?? to;

    return AppPalette(
      oliveLight: mix(oliveLight, other.oliveLight),
      oliveTint: mix(oliveTint, other.oliveTint),
      track: mix(track, other.track),
      saffron: mix(saffron, other.saffron),
      tomato: mix(tomato, other.tomato),
      darkSurface: mix(darkSurface, other.darkSurface),
      darkTrack: mix(darkTrack, other.darkTrack),
    );
  }
}
