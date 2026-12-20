import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_palette.dart';

/// The round icon at the start of a glass row, such as on Profile.
class RowIcon extends StatelessWidget {
  const new({required this.icon, required this.color, super.key});

  final IconData icon;
  final Color color;

  static const size = 44.0;
  static const _icon = 22.0;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppPalette.of(context).oliveTint,
        shape: .circle,
      ),
      child: Icon(icon, size: _icon, color: color),
    );
  }
}
