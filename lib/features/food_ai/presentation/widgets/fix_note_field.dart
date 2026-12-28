import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';

/// A few lines about what is really on the plate. The keyboard's own
/// microphone can fill it too, where the phone knows the language.
class FixNoteField extends StatelessWidget {
  const new({required this.controller, super.key});

  /// The server reads no more.
  static const maxLength = 300;

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return GlassSurface(
      borderRadius: AppRadii.card,
      fill: colors.surface.withValues(alpha: AppGlass.fieldFill),
      blurred: false,
      child: Padding(
        padding: const .all(AppSpacing.gap18),
        child: TextField(
          controller: controller,
          autofocus: true,
          minLines: 3,
          maxLines: 5,
          maxLength: maxLength,
          textCapitalization: .sentences,
          style: AppTypography.body.copyWith(color: colors.onSurface),
          decoration: InputDecoration(
            hintText: AppLocalizations.of(context).fixResultHint,
            hintMaxLines: 3,
            hintStyle: AppTypography.body.copyWith(
              color: colors.onSurfaceVariant,
            ),
            border: InputBorder.none,
            counterText: '',
            isDense: true,
            contentPadding: EdgeInsets.zero,
          ),
        ),
      ),
    );
  }
}
