import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/features/nutrition/domain/services/own_meal_edits.dart';

/// Where the user names their meal or recipe, in a white pill.
class OwnMealNameField extends StatelessWidget {
  const new({required this.controller, this.label, this.hint, super.key});

  final TextEditingController controller;

  /// Null for the words of an own meal.
  final String? label;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final texts = AppLocalizations.of(context);

    return GlassSurface(
      borderRadius: AppRadii.pill,
      fill: colors.surface.withValues(alpha: AppGlass.fieldFill),
      blurred: false,
      child: Padding(
        padding: const .symmetric(horizontal: AppSpacing.gap18),
        child: TextField(
          controller: controller,
          style: AppTypography.body.copyWith(color: colors.onSurface),
          textCapitalization: .sentences,
          textInputAction: .done,
          inputFormatters: [
            LengthLimitingTextInputFormatter(OwnMealEdits.maxNameLength),
          ],
          decoration: InputDecoration(
            labelText: label ?? texts.ownMealName,
            hintText: hint ?? texts.ownMealNameHint,
            labelStyle: AppTypography.caption.copyWith(
              color: colors.onSurfaceVariant,
            ),
            hintStyle: AppTypography.body.copyWith(
              color: colors.onSurfaceVariant,
            ),
            border: InputBorder.none,
            isDense: true,
            contentPadding: const .symmetric(vertical: AppSpacing.gap10),
          ),
        ),
      ),
    );
  }
}
