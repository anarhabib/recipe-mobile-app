import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/features/recipes/domain/entities/recipe_feedback.dart';

/// Where the user adds a few words to their feedback. It grows with the
/// text up to five lines.
class FeedbackNoteField extends StatelessWidget {
  const new({required this.controller, super.key});

  static const _minLines = 2;
  static const _maxLines = 5;

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final texts = AppLocalizations.of(context);
    final muted = colors.onSurfaceVariant;

    return GlassSurface(
      borderRadius: AppRadii.listCardSmall,
      fill: colors.surface.withValues(alpha: AppGlass.fieldFill),
      blurred: false,
      child: Padding(
        padding: const .symmetric(horizontal: AppSpacing.gap18),
        child: TextField(
          controller: controller,
          style: AppTypography.body.copyWith(color: colors.onSurface),
          minLines: _minLines,
          maxLines: _maxLines,
          textCapitalization: .sentences,
          inputFormatters: [
            LengthLimitingTextInputFormatter(RecipeFeedback.maxNoteLength),
          ],
          decoration: InputDecoration(
            labelText: texts.feedbackNote,
            hintText: texts.feedbackNoteHint,
            labelStyle: AppTypography.caption.copyWith(color: muted),
            hintStyle: AppTypography.body.copyWith(color: muted),
            alignLabelWithHint: true,
            border: InputBorder.none,
            isDense: true,
            contentPadding: const .symmetric(vertical: AppSpacing.gap10),
          ),
        ),
      ),
    );
  }
}
