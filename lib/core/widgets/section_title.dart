import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_typography.dart';

/// The title of a section on a screen, such as "Kitchens".
class SectionTitle extends StatelessWidget {
  const new(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Semantics(header: true, child: Text(text, style: AppTypography.h2));
  }
}
