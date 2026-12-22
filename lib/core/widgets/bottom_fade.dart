import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_colors.dart';

/// Fades a list out just above a bar that stays at the bottom, instead of
/// cutting it.
class BottomFade extends StatelessWidget {
  const new({required this.child, super.key});

  final Widget child;

  static const _height = 24.0;

  @override
  Widget build(BuildContext context) {
    const visible = AppColors.ink;

    return ShaderMask(
      // Keeps the list only where the gradient is solid; its color doesn't
      // matter.
      blendMode: .dstIn,
      shaderCallback: (bounds) => LinearGradient(
        begin: .bottomCenter,
        end: .topCenter,
        colors: [visible.withValues(alpha: 0), visible],
        stops: [0, _height / bounds.height],
      ).createShader(bounds),
      child: child,
    );
  }
}
