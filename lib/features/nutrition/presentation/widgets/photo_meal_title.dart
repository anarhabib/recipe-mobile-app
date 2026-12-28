import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/blur_swap.dart';
import 'package:nush/features/nutrition/domain/services/own_meal_edits.dart';

/// The meal's name, which a tap changes, and what the food weighs.
class PhotoMealTitle extends StatelessWidget {
  const new({required this.controller, required this.grams, super.key});

  final TextEditingController controller;
  final double grams;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final total = texts.draftTotalGrams(grams.round());

    return Row(
      spacing: AppSpacing.gap10,
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            style: AppTypography.h2.copyWith(color: colors.onSurface),
            minLines: 1,
            maxLines: 2,
            textInputAction: .done,
            textCapitalization: .sentences,
            inputFormatters: [
              LengthLimitingTextInputFormatter(OwnMealEdits.maxNameLength),
            ],
            decoration: InputDecoration(
              hintText: texts.ownMealName,
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
              suffixIcon: const Icon(Icons.edit_rounded, size: 18),
              suffixIconConstraints: const BoxConstraints(
                minWidth: AppSpacing.tapTarget,
              ),
            ),
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: AppRadii.pill,
          ),
          child: Padding(
            padding: const .symmetric(
              horizontal: AppSpacing.gap14,
              vertical: AppSpacing.gap10,
            ),
            child: BlurSwap(
              child: Text(
                total,
                key: ValueKey(total),
                style: AppTypography.labelStrong,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
