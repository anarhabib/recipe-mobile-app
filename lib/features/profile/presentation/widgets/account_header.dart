import 'package:flutter/widgets.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';

/// The title of an account page, with an optional line under it.
class AccountHeader extends StatelessWidget {
  const new({required this.title, this.text, super.key});

  final String title;
  final String? text;

  @override
  Widget build(BuildContext context) {
    final text = this.text;

    return Column(
      crossAxisAlignment: .start,
      spacing: AppSpacing.gap10,
      children: [
        Semantics(header: true, child: Text(title, style: AppTypography.h1)),
        // Ink, not muted: a strong glow is behind it.
        if (text != null) Text(text, style: AppTypography.body),
      ],
    );
  }
}
