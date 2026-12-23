import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/profile/data/avatar_source.dart';
import 'package:mise/features/profile/presentation/widgets/profile_layout.dart';

/// The user's round photo. Without one, or until it has loaded, the first
/// letter of the name stands there.
class UserAvatar extends ConsumerWidget {
  const new({
    required this.photoUrl,
    required this.letter,
    this.size = ProfileLayout.avatar,
    super.key,
  });

  final String? photoUrl;
  final String letter;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final url = photoUrl;

    return ExcludeSemantics(
      child: ClipOval(
        child: SizedBox.square(
          dimension: size,
          child: ColoredBox(
            color: AppPalette.of(context).oliveTint,
            child: Stack(
              fit: .expand,
              children: [
                Center(
                  child: Text(
                    letter,
                    style: size < ProfileLayout.avatar
                        ? AppTypography.labelStrong
                        : AppTypography.h1,
                    textScaler: TextScaler.noScaling,
                  ),
                ),
                if (url != null)
                  Image(
                    image: ref.watch(avatarSourceProvider)(url),
                    fit: .cover,
                    frameBuilder: _fadeIn,
                    errorBuilder: (_, _, _) => const SizedBox.shrink(),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _fadeIn(
    BuildContext context,
    Widget photo,
    int? frame,
    bool isReady,
  ) {
    if (isReady) return photo;

    return AnimatedOpacity(
      opacity: frame == null ? 0 : 1,
      duration: ReducedMotion.duration(context, AppDurations.photoFade),
      curve: AppCurves.smoothOut,
      child: photo,
    );
  }
}
