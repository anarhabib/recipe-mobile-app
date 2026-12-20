import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/features/nutrition/domain/services/own_meal_edits.dart';

/// Where the user names their meal, in a white pill.
class OwnMealNameField extends StatelessWidget {
  const new({required this.controller, super.key});

  final TextEditingController controller;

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
            labelText: texts.ownMealName,
            hintText: texts.ownMealNameHint,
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
