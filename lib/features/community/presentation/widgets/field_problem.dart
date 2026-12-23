import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_typography.dart';

/// What is wrong with the field above it. A screen reader says it at once.
class FieldProblem extends StatelessWidget {
  const new({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Text(
        text,
        style: AppTypography.caption.copyWith(
          color: Theme.of(context).colorScheme.error,
        ),
      ),
    );
  }
}
