import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';

/// A field on the sheet that changes the public profile, with its label
/// inside.
class ProfileTextField extends StatelessWidget {
  const new({
    required this.controller,
    required this.label,
    required this.hint,
    required this.maxLength,
    this.maxLines = 1,
    super.key,
  });

  static const bioLines = 3;

  final TextEditingController controller;
  final String label;
  final String hint;

  /// In characters. More can't be typed.
  final int maxLength;

  /// The field grows with the text up to this many lines.
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final muted = colors.onSurfaceVariant;

    return GlassSurface(
      borderRadius: AppRadii.listCardLarge,
      fill: colors.surface.withValues(alpha: AppGlass.fieldFill),
      blurred: false,
      child: Padding(
        padding: const .symmetric(horizontal: AppSpacing.gap18),
        child: TextField(
          controller: controller,
          style: AppTypography.body.copyWith(color: colors.onSurface),
          textCapitalization: .sentences,
          textInputAction: .done,
          keyboardType: .text,
          minLines: 1,
          maxLines: maxLines,
          inputFormatters: [LengthLimitingTextInputFormatter(maxLength)],
          decoration: InputDecoration(
            labelText: label,
            hintText: hint,
            labelStyle: AppTypography.caption.copyWith(color: muted),
            hintStyle: AppTypography.body.copyWith(color: muted),
            border: InputBorder.none,
            isDense: true,
            contentPadding: const .symmetric(vertical: AppSpacing.gap10),
          ),
        ),
      ),
    );
  }
}
