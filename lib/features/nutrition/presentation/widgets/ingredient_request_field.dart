import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/features/nutrition/domain/repositories/ingredient_request_repository.dart';

/// Where the user writes the name of the missing ingredient.
class IngredientRequestField extends StatelessWidget {
  const new({
    required this.controller,
    required this.onSubmitted,
    this.label,
    super.key,
  });

  final String? label;

  final TextEditingController controller;
  final VoidCallback onSubmitted;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final muted = colors.onSurfaceVariant;

    return GlassSurface(
      borderRadius: AppRadii.listCardSmall,
      fill: colors.surface.withValues(alpha: AppGlass.fieldFill),
      blurred: false,
      child: Padding(
        padding: const .symmetric(horizontal: AppSpacing.gap18),
        child: TextField(
          controller: controller,
          autofocus: true,
          style: AppTypography.body.copyWith(color: colors.onSurface),
          textCapitalization: .sentences,
          textInputAction: .send,
          onSubmitted: (_) => onSubmitted(),
          inputFormatters: [
            LengthLimitingTextInputFormatter(
              IngredientRequestRepository.maxNameLength,
            ),
          ],
          decoration: InputDecoration(
            labelText:
                label ?? AppLocalizations.of(context).ingredientRequestName,
            labelStyle: AppTypography.caption.copyWith(color: muted),
            border: InputBorder.none,
            isDense: true,
            contentPadding: const .symmetric(vertical: AppSpacing.gap10),
          ),
        ),
      ),
    );
  }
}
