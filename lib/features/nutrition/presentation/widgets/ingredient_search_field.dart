import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';

/// The white search field of the ingredient sheet. An X clears it.
class IngredientSearchField extends StatelessWidget {
  const new({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final texts = AppLocalizations.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: AppRadii.pill,
      ),
      child: Padding(
        padding: const .only(left: AppSpacing.gap16),
        child: Row(
          spacing: AppSpacing.gap10,
          children: [
            Icon(Icons.search, color: colors.onSurfaceVariant),
            Expanded(
              child: TextField(
                controller: controller,
                autofocus: true,
                style: AppTypography.body.copyWith(color: colors.onSurface),
                textInputAction: .search,
                decoration: InputDecoration(
                  hintText: texts.ownMealSearch,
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
            child: Icon(
              Icons.close,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          );
        },
      ),
    );
  }
}
