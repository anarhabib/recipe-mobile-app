import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_typography.dart';

/// A small muted text under something, such as where a photo is sent.
class QuietNote extends StatelessWidget {
  const new(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTypography.caption.copyWith(
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    );
  }
}
