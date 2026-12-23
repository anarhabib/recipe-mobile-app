import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/ink_pill_button.dart';

/// In place of content that isn't there yet: an icon that says what belongs
/// here, a sentence and, when there is a next step, a button to it
/// (`docs/DESIGN.md` §3).
///
/// It doesn't animate by itself. The page brings it in with `RiseIn`.
class EmptyNote extends StatelessWidget {
  const new({
    required this.icon,
    required this.text,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final IconData icon;
  final String text;

  /// The button is there when both are given.
  final String? actionLabel;
  final VoidCallback? onAction;

  static const _circle = 64.0;
  static const _icon = 28.0;

  @override
  Widget build(BuildContext context) {
    final actionLabel = this.actionLabel;
    final onAction = this.onAction;

    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const .symmetric(vertical: AppSpacing.gap18),
        child: Column(
          spacing: AppSpacing.gap14,
          children: [
            ExcludeSemantics(
              child: Container(
                width: _circle,
                height: _circle,
                decoration: BoxDecoration(
                  color: AppPalette.of(context).oliveTint,
                  shape: .circle,
                ),
                child: Icon(
                  icon,
                  size: _icon,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            Text(text, textAlign: .center, style: AppTypography.body),
            if (actionLabel != null && onAction != null)
              InkPillButton(label: actionLabel, onTap: onAction),
          ],
        ),
      ),
    );
  }
}
