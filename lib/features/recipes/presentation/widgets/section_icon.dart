import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_palette.dart';

/// An icon on a light olive circle, where a section has no dish photo.
class SectionIcon extends StatelessWidget {
  const new({required this.icon, required this.size, super.key});

  static const _iconShare = 0.45;

  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppPalette.of(context).oliveTint,
        shape: .circle,
      ),
      child: Icon(
        icon,
        size: size * _iconShare,
        color: Theme.of(context).colorScheme.primary,
      ),
    );
  }
}
