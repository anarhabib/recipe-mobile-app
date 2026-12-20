import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/features/profile/presentation/widgets/profile_layout.dart';

/// A glass text field on an account page. It never corrects what is typed:
/// emails, passwords and names aren't words.
class AccountField extends StatelessWidget {
  const new({
    required this.controller,
    required this.hint,
    required this.onSubmitted,
    this.autofillHints,
    this.keyboardType,
    this.inputFormatters,
    this.action = TextInputAction.done,
    this.isHidden = false,
    this.before,
    this.after,
    super.key,
  });

  final TextEditingController controller;
  final String hint;

  /// What the keyboard's button does. Null moves to the next field.
  final VoidCallback? onSubmitted;

  /// What the phone may fill in from its saved passwords.
  final List<String>? autofillHints;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputAction action;

  /// Shows dots, for a password.
  final bool isHidden;

  /// Stand in front of the text and behind it.
  final Widget? before;
  final Widget? after;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final onSubmitted = this.onSubmitted;

    return GlassSurface(
      borderRadius: AppRadii.pill,
      fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
      blurred: false,
      child: Padding(
        padding: .only(
          left: ProfileLayout.fieldInset,
          right: after == null ? ProfileLayout.fieldInset : 0,
        ),
        child: Row(
          children: [
            ?before,
            Expanded(
              child: TextField(
                controller: controller,
                style: AppTypography.body.copyWith(color: colors.onSurface),
                obscureText: isHidden,
                autocorrect: false,
                enableSuggestions: false,
                autofillHints: autofillHints,
                keyboardType: keyboardType,
                inputFormatters: inputFormatters,
                textInputAction: action,
                onSubmitted: onSubmitted == null ? null : (_) => onSubmitted(),
                decoration: InputDecoration(
                  hintText: hint,
                  hintStyle: AppTypography.body.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: const .symmetric(vertical: AppSpacing.gap16),
                ),
              ),
            ),
            ?after,
          ],
        ),
      ),
    );
  }
}
