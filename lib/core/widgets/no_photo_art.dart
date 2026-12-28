import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_colors.dart';

/// What is in the place of a recipe that has no photo yet (DESIGN.md §1d): our
/// own drawing of an empty plate with a crossed-out camera, on a light
/// background, so nobody takes it for the dish.
class NoPhotoArt extends StatelessWidget {
  const new({super.key});

  static const asset = 'assets/images/no_photo.svg';

  /// The drawing's share of the box.
  static const _share = 0.7;

  static const _saffronGlow = 0.28;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(color: AppColors.background),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: .topLeft,
            colors: [
              AppColors.oliveTint,
              AppColors.oliveTint.withValues(alpha: 0),
            ],
          ),
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: .bottomRight,
              colors: [
                AppColors.saffron.withValues(alpha: _saffronGlow),
                AppColors.saffron.withValues(alpha: 0),
              ],
            ),
          ),
          child: Center(
            child: FractionallySizedBox(
              widthFactor: _share,
              heightFactor: _share,
              child: SvgPicture.asset(asset, excludeFromSemantics: true),
            ),
          ),
        ),
      ),
    );
  }
}
