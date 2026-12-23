import 'package:flutter/widgets.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/pressable.dart';

/// A quiet line of text that can be tapped, such as "Forgot your password?".
class AccountTextLink extends StatelessWidget {
  const new({required this.label, required this.onTap, super.key});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
        child: Center(
          heightFactor: 1,
          child: Text(
            label,
            textAlign: .center,
            style: AppTypography.labelStrong,
          ),
        ),
      ),
    );
  }
}
