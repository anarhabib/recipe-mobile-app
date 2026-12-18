import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/looping_arrow.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/profile/presentation/widgets/profile_layout.dart';

/// A small white pill with an ↗ arrow that opens a web page. The arrow
/// flies through while it is pressed (animation 35).
class CreditLink extends StatefulWidget {
  const new({
    required this.text,
    required this.semanticLabel,
    required this.onTap,
    super.key,
  });

  final String text;

  /// Says which photo the link belongs to, because [text] is the same on
  /// many cards.
  final String semanticLabel;
  final VoidCallback onTap;

  @override
  State<CreditLink> createState() => _CreditLinkState();
}

class _CreditLinkState extends State<CreditLink> {
  var _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      link: true,
      label: widget.semanticLabel,
      onTap: widget.onTap,
      excludeSemantics: true,
      child: Pressable(
        onTap: widget.onTap,
        onPressedChanged: (isPressed) => setState(() => _isPressed = isPressed),
        // The pill is 36 px tall, in a tap area of 48 px.
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: _LinkPill(text: widget.text, isPressed: _isPressed),
          ),
        ),
      ),
    );
  }
}

class _LinkPill extends StatelessWidget {
  const new({required this.text, required this.isPressed});

  final String text;
  final bool isPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      constraints: const BoxConstraints(minHeight: ProfileLayout.linkHeight),
      padding: const .symmetric(horizontal: AppSpacing.gap12),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: AppRadii.pill,
      ),
      child: Row(
        mainAxisSize: .min,
        spacing: AppSpacing.gap6,
        children: [
          Flexible(child: Text(text, style: AppTypography.captionStrong)),
          ClipOval(
            child: LoopingArrow(
              isPressed: isPressed,
              size: ProfileLayout.linkArrow,
              color: colors.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
