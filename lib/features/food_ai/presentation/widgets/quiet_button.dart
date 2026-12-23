import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/pressable.dart';

/// The second choice under a page's main button: only its text.
class QuietButton extends StatelessWidget {
  const new({required this.label, required this.onTap, super.key});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
        alignment: .center,
        child: Text(
          label,
          textAlign: .center,
          style: AppTypography.labelStrong,
        ),
      ),
    );
  }
}
