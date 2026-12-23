import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/motion/reduced_motion.dart';
import 'package:nush/core/widgets/blur_swap.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/profile/presentation/widgets/profile_layout.dart';

/// The user's own round photo as a button, with a small camera on its edge.
/// While [onTap] works, a spinner is in the camera's place.
class AvatarButton extends StatefulWidget {
  const new({
    required this.avatar,
    required this.hasPhoto,
    required this.onTap,
    super.key,
  });

  final Widget avatar;
  final bool hasPhoto;
  final Future<void> Function() onTap;

  @override
  State<AvatarButton> createState() => _AvatarButtonState();
}

class _AvatarButtonState extends State<AvatarButton> {
  var _isBusy = false;

  Future<void> _tap() async {
    if (_isBusy) return;

    setState(() => _isBusy = true);
    await widget.onTap();
    if (mounted) setState(() => _isBusy = false);
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Pressable(
      onTap: () => unawaited(_tap()),
      semanticLabel: widget.hasPhoto ? texts.avatarChange : texts.avatarAdd,
      child: Stack(
        clipBehavior: .none,
        children: [
          widget.avatar,
          Positioned(right: 0, bottom: 0, child: _Camera(isBusy: _isBusy)),
        ],
      ),
    );
  }
}

class _Camera extends StatelessWidget {
  const new({required this.isBusy});

  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: ProfileLayout.cameraBadge,
      height: ProfileLayout.cameraBadge,
      alignment: .center,
      decoration: BoxDecoration(
        color: colors.inverseSurface,
        shape: .circle,
        border: .all(color: colors.surface, width: ProfileLayout.cameraRing),
      ),
      child: BlurSwap(
        child: SizedBox.square(
          key: ValueKey(isBusy),
          dimension: ProfileLayout.cameraIcon,
          child: isBusy
              ? CircularProgressIndicator(
                  // Stands still when animations are off.
                  value: ReducedMotion.isOn(context)
                      ? ProfileLayout.stillSpinner
                      : null,
                  strokeWidth: ProfileLayout.cameraRing,
                  color: colors.onInverseSurface,
                )
              : Icon(
                  Icons.photo_camera_rounded,
                  size: ProfileLayout.cameraIcon,
                  color: colors.onInverseSurface,
                ),
        ),
      ),
    );
  }
}
