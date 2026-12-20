import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/profile/presentation/widgets/account_field.dart';
import 'package:mise/features/profile/presentation/widgets/profile_layout.dart';

/// A password, hidden until the eye is tapped.
class PasswordField extends StatefulWidget {
  const new({
    required this.controller,
    required this.isNew,
    required this.onSubmitted,
    super.key,
  });

  final TextEditingController controller;

  /// A new password shows its rule, and the phone offers to make one up.
  final bool isNew;
  final VoidCallback onSubmitted;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  var _isHidden = true;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return AccountField(
      controller: widget.controller,
      hint: widget.isNew ? texts.fieldNewPassword : texts.fieldPassword,
      autofillHints: [
        if (widget.isNew) AutofillHints.newPassword else AutofillHints.password,
      ],
      isHidden: _isHidden,
      onSubmitted: widget.onSubmitted,
      after: Pressable(
        onTap: () => setState(() => _isHidden = !_isHidden),
        semanticLabel: _isHidden ? texts.passwordShow : texts.passwordHide,
        child: SizedBox.square(
          dimension: AppSpacing.tapTarget,
          child: Icon(
            _isHidden
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            size: ProfileLayout.fieldIcon,
          ),
        ),
      ),
    );
  }
}
