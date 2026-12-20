import 'package:flutter/widgets.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/section_title.dart';

/// A question on the body page and its answers, one under the other.
class GoalQuestion extends StatelessWidget {
  const new({required this.title, required this.children, super.key});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap8,
      children: [SectionTitle(title), ...children],
    );
  }
}
