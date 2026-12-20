import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';

/// The title of the goals or body page and a line about it.
class GoalsHeader extends StatelessWidget {
  const new({required this.title, required this.text, super.key});

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      spacing: AppSpacing.gap10,
      children: [
        Semantics(header: true, child: Text(title, style: AppTypography.h1)),
        // Ink, not muted: a strong glow is behind it.
        Text(text, style: AppTypography.body),
      ],
    );
  }
}
