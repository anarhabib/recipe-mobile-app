import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/pressable.dart';

/// A small glass pill that puts [count] newly ticked ingredients into the
/// pantry. It is drawn 36 px tall in a 48 px tap area.
class KeepAtHomeButton extends StatelessWidget {
  const new({
    required this.text,
    required this.count,
    required this.onTap,
    super.key,
  });

  /// How tall the pill is drawn.
  static const height = 36.0;

  final String text;

  /// For screen readers.
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final surface = Theme.of(context).colorScheme.surface;

    return Semantics(
      button: true,
      label: texts.recipeKeepAtHomeLabel(count),
      onTap: onTap,
      excludeSemantics: true,
      child: Pressable(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: GlassSurface(
              borderRadius: AppRadii.pill,
              fill: surface.withValues(alpha: AppGlass.meshCardFill),
              blurred: false,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: height),
                child: _Label(text: text),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const new({required this.text});

  static const _iconSize = 18.0;

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: AppSpacing.gap12),
      child: Row(
        mainAxisSize: .min,
        spacing: AppSpacing.gap6,
        children: [
          // The pantry's icon on Profile.
          const Icon(Icons.kitchen_outlined, size: _iconSize),
          Flexible(child: Text(text, style: AppTypography.caption)),
        ],
      ),
    );
  }
}
