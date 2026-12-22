import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';

/// The dish's name and a small line under it, such as its kitchen, in white
/// over a card's photo.
class PhotoCardTitle extends StatelessWidget {
  const new({required this.title, required this.subtitle, super.key});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    const color = AppColors.onDark;
    final subtitle = this.subtitle;

    return Column(
      crossAxisAlignment: .start,
      spacing: AppSpacing.gap6,
      children: [
        Text(
          title,
          maxLines: 2,
          overflow: .ellipsis,
          style: AppTypography.photoCardTitle.copyWith(
            color: color,
            shadows: AppShadows.textOnPhoto,
          ),
        ),
        if (subtitle != null)
          Text(
            subtitle,
            maxLines: 1,
            overflow: .ellipsis,
            style: AppTypography.caption.copyWith(
              color: color,
              shadows: AppShadows.textOnPhoto,
            ),
          ),
      ],
    );
  }
}
