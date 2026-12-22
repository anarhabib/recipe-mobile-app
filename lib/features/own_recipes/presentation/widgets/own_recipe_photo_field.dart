import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/photos/own_photo_name.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/catalog_photo.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/own_recipes/presentation/widgets/own_recipe_layout.dart';

/// The place of the dish's photo. A tap adds one or changes it.
class OwnRecipePhotoField extends StatelessWidget {
  const new({
    required this.newPhoto,
    required this.file,
    required this.onTap,
    super.key,
  });

  /// The photo picked just now, which isn't saved yet.
  final Uint8List? newPhoto;

  /// The saved photo's file name. Without either there is a camera.
  final String? file;
  final VoidCallback onTap;

  Widget? get _photo {
    if (newPhoto case final bytes?) {
      return Image.memory(
        bytes,
        fit: .cover,
        gaplessPlayback: true,
        excludeFromSemantics: true,
      );
    }
    final file = this.file;
    if (file == null) return null;

    return CatalogPhoto(
      file: OwnPhotoName.imageOf(file),
      standIn: CatalogPhoto.nothing,
    );
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final photo = _photo;

    return Pressable(
      onTap: onTap,
      semanticLabel: photo == null
          ? texts.ownRecipePhotoAdd
          : texts.ownRecipePhotoChangeLabel,
      child: AspectRatio(
        aspectRatio: OwnRecipeLayout.photoShape,
        child: photo == null
            ? const _EmptyPlace()
            : ClipRRect(
                borderRadius: AppRadii.card,
                child: Stack(
                  fit: .expand,
                  children: [
                    photo,
                    const Positioned(
                      left: AppSpacing.gap14,
                      bottom: AppSpacing.gap14,
                      child: _ChangePill(),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

class _EmptyPlace extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return GlassSurface(
      borderRadius: AppRadii.card,
      fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
      blurred: false,
      child: Center(
        child: Column(
          mainAxisSize: .min,
          spacing: AppSpacing.gap8,
          children: [
            Icon(
              Icons.photo_camera_outlined,
              size: OwnRecipeLayout.cameraIcon,
              color: colors.primary,
            ),
            Text(
              AppLocalizations.of(context).ownRecipePhotoAdd,
              style: AppTypography.labelStrong,
            ),
          ],
        ),
      ),
    );
  }
}

/// "Change" on dark glass, like the pills on the photo cards.
class _ChangePill extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      borderRadius: AppRadii.pill,
      fill: AppGlass.darkButton,
      tinted: true,
      shadows: const [],
      child: Padding(
        padding: const .symmetric(
          horizontal: AppSpacing.gap14,
          vertical: AppSpacing.gap8,
        ),
        child: Row(
          mainAxisSize: .min,
          spacing: AppSpacing.gap6,
          children: [
            const Icon(
              Icons.photo_camera_outlined,
              size: OwnRecipeLayout.pillIcon,
              color: AppColors.onDark,
            ),
            Text(
              AppLocalizations.of(context).ownRecipePhotoChange,
              style: AppTypography.captionStrong.copyWith(
                color: AppColors.onDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
