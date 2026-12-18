import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_shadows.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';

/// The dish's name and its kitchen, in white over a card's photo.
class PhotoCardTitle extends StatelessWidget {
  const new({required this.title, required this.kitchen, super.key});

  final String title;
  final String? kitchen;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surface;
    final kitchen = this.kitchen;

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
        if (kitchen != null)
          Text(
            kitchen,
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
