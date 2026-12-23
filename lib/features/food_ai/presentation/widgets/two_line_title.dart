import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_typography.dart';

/// The two-weight headline of the AI pages, such as "Boşqabın / şəkli".
class TwoLineTitle extends StatelessWidget {
  const new({required this.light, required this.bold, super.key});

  final String light;
  final String bold;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: '$light\n', style: AppTypography.headlineLight),
            TextSpan(text: bold, style: AppTypography.headlineBold),
          ],
        ),
      ),
    );
  }
}
