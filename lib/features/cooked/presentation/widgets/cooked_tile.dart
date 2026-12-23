import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/cooked/domain/entities/cooked_post.dart';
import 'package:mise/features/cooked/presentation/widgets/cooked_layout.dart';
import 'package:mise/features/cooked/presentation/widgets/cooked_photo.dart';

/// A small photo in the strip. A tap opens it on the page with all of them.
class CookedTile extends StatelessWidget {
  const new({required this.post, required this.onTap, super.key});

  final CookedPost post;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final pixels =
        CookedLayout.tile *
        CookedLayout.photoShape *
        MediaQuery.devicePixelRatioOf(context);

    return Pressable(
      onTap: onTap,
      semanticLabel: post.isMine
          ? texts.cookedPhotoMine
          : texts.cookedPhotoBy(post.handle),
      child: ClipRRect(
        borderRadius: AppRadii.listCardSmall,
        child: SizedBox.square(
          dimension: CookedLayout.tile,
          child: CookedPhoto(post: post, decodeWidth: pixels.round()),
        ),
      ),
    );
  }
}
