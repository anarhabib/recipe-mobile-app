import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_dark_colors.dart';
import 'package:mise/core/theme/app_glass.dart';

/// Our colors that Material's `ColorScheme` has no place for, in a light
/// and a dark set.
///
/// Read them with `AppPalette.of(context)`.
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
    required this.meshBase,
    required this.glowStrength,
    required this.glassBorder,
    required this.glassHighlight,
    required this.glassShadows,
    required this.navCircle,
    required this.ringCard,
    required this.onInverseSoft,
  });

  static const light = AppPalette(
    oliveLight: AppColors.oliveLight,
    oliveTint: AppColors.oliveTint,
    track: AppColors.track,
    saffron: AppColors.saffron,
    tomato: AppColors.tomato,
    darkSurface: AppColors.darkSurface,
    darkTrack: AppColors.darkTrack,
    meshBase: AppColors.background,
    glowStrength: 1,
    glassBorder: AppGlass.plainBorder,
    glassHighlight: AppGlass.plainHighlight,
    glassShadows: true,
    navCircle: AppGlass.darkCircle,
    ringCard: AppGlass.darkCard,
    onInverseSoft: AppColors.softOnDark,
  );

  static const dark = AppPalette(
    oliveLight: AppColors.oliveLight,
    oliveTint: AppDarkColors.oliveTint,
    track: AppDarkColors.track,
    saffron: AppColors.saffron,
    tomato: AppColors.tomatoOnDark,
    darkSurface: AppColors.darkSurface,
    darkTrack: AppColors.darkTrack,
    meshBase: AppDarkColors.background,
    glowStrength: AppGlass.darkGlowStrength,
    glassBorder: AppGlass.nightBorder,
    glassHighlight: AppGlass.darkHighlight,
    glassShadows: false,
    navCircle: AppGlass.nightCircle,
    ringCard: AppGlass.nightCard,
    onInverseSoft: AppColors.muted,
  );

  final Color oliveLight;
  final Color oliveTint;
  final Color track;
  final Color saffron;

  /// Dots and bars. In dark mode the lighter tomato, which keeps 3:1.
  final Color tomato;
  final Color darkSurface;
  final Color darkTrack;

  /// The calm color under the mesh gradient's glows.
  final Color meshBase;

  /// How strong the mesh glows are, from 0 to 1.
  final double glowStrength;

  /// Opacities of the light edge and top line of plain glass.
  final double glassBorder;
  final double glassHighlight;

  /// Whether plain glass casts its soft shadow. On a dark screen a shadow
  /// shows only as a smudge.
  final bool glassShadows;

  /// The tab circles and the closed Search circle.
  final Color navCircle;

  /// The glass card with the Diary's rings, which has light text.
  final Color ringCard;

  /// Quieter text on a main button: light on the dark button, muted on
  /// the light one in dark mode.
  final Color onInverseSoft;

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
    Color? meshBase,
    double? glowStrength,
    double? glassBorder,
    double? glassHighlight,
    bool? glassShadows,
    Color? navCircle,
    Color? ringCard,
    Color? onInverseSoft,
  }) {
    return AppPalette(
      oliveLight: oliveLight ?? this.oliveLight,
      oliveTint: oliveTint ?? this.oliveTint,
      track: track ?? this.track,
      saffron: saffron ?? this.saffron,
      tomato: tomato ?? this.tomato,
      darkSurface: darkSurface ?? this.darkSurface,
      darkTrack: darkTrack ?? this.darkTrack,
      meshBase: meshBase ?? this.meshBase,
      glowStrength: glowStrength ?? this.glowStrength,
      glassBorder: glassBorder ?? this.glassBorder,
      glassHighlight: glassHighlight ?? this.glassHighlight,
      glassShadows: glassShadows ?? this.glassShadows,
      navCircle: navCircle ?? this.navCircle,
      ringCard: ringCard ?? this.ringCard,
      onInverseSoft: onInverseSoft ?? this.onInverseSoft,
    );
  }

  @override
  AppPalette lerp(AppPalette? other, double t) {
    if (other == null) return this;

    Color mix(Color from, Color to) => Color.lerp(from, to, t) ?? to;
    double blend(double from, double to) => from + (to - from) * t;

    return AppPalette(
      oliveLight: mix(oliveLight, other.oliveLight),
      oliveTint: mix(oliveTint, other.oliveTint),
      track: mix(track, other.track),
      saffron: mix(saffron, other.saffron),
      tomato: mix(tomato, other.tomato),
      darkSurface: mix(darkSurface, other.darkSurface),
      darkTrack: mix(darkTrack, other.darkTrack),
      meshBase: mix(meshBase, other.meshBase),
      glowStrength: blend(glowStrength, other.glowStrength),
      glassBorder: blend(glassBorder, other.glassBorder),
      glassHighlight: blend(glassHighlight, other.glassHighlight),
      glassShadows: t < 0.5 ? glassShadows : other.glassShadows,
      navCircle: mix(navCircle, other.navCircle),
      ringCard: mix(ringCard, other.ringCard),
      onInverseSoft: mix(onInverseSoft, other.onInverseSoft),
    );
  }
}
