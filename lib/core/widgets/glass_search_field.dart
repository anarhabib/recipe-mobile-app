import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/pressable.dart';

/// A glass search field, such as the one over the pantry's ingredients. An X
/// clears it.
class GlassSearchField extends StatelessWidget {
  const new({required this.controller, required this.hint, super.key});

  final TextEditingController controller;
  final String hint;

  static const _searchIcon = 22.0;
  static const _clearIcon = 20.0;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return GlassSurface(
      borderRadius: AppRadii.pill,
      fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
      blurred: false,
      child: Padding(
        padding: const .only(left: AppSpacing.gap16),
        child: Row(
          spacing: AppSpacing.gap10,
          children: [
            Icon(
              Icons.search,
              size: _searchIcon,
              color: colors.onSurfaceVariant,
            ),
            Expanded(
              child: TextField(
                controller: controller,
                style: AppTypography.body.copyWith(color: colors.onSurface),
                textInputAction: .search,
                decoration: InputDecoration(
                  hintText: hint,
                  hintStyle: AppTypography.body.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  // Makes the field 48 px tall, so it is easy to tap.
                  contentPadding: const .symmetric(vertical: AppSpacing.gap14),
                ),
              ),
            ),
            _ClearButton(controller: controller),
          ],
        ),
      ),
    );
  }
}

/// Its place is kept while the field is empty, so the text doesn't move.
class _ClearButton extends StatelessWidget {
  const new({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: AppSpacing.tapTarget,
      // Rebuilds only this button while the user types.
      child: ValueListenableBuilder(
        valueListenable: controller,
        builder: (context, value, _) {
          if (value.text.isEmpty) return const SizedBox.shrink();

          return Pressable(
            onTap: controller.clear,
            semanticLabel: AppLocalizations.of(context).pantrySearchClear,
            child: const Icon(
              Icons.close_rounded,
              size: GlassSearchField._clearIcon,
            ),
          );
        },
      ),
    );
  }
}
