import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/core/widgets/sheet_grab.dart';
import 'package:nush/features/nutrition/presentation/widgets/ingredient_request_field.dart';
import 'package:nush/features/recipes/presentation/widgets/feedback_send_button.dart';

/// Asks which ingredient is missing. Pops with true once it is sent. When
/// sending fails it stays open, so the name isn't lost.
class IngredientRequestSheet extends StatefulWidget {
  const new({
    required this.name,
    required this.onSend,
    this.title,
    this.label,
    super.key,
  });

  /// What is asked, when it isn't an ingredient.
  final String? title;

  /// The field's label, when it isn't an ingredient.
  final String? label;

  /// What the field starts with.
  final String name;

  /// Sends the name and says whether it arrived.
  final Future<bool> Function(String name) onSend;

  @override
  State<IngredientRequestSheet> createState() => _IngredientRequestSheetState();
}

class _IngredientRequestSheetState extends State<IngredientRequestSheet> {
  late final _name = TextEditingController(text: widget.name);
  bool _isSending = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (_name.text.trim().isEmpty || _isSending) return;

    setState(() => _isSending = true);
    final isSent = await widget.onSend(_name.text);
    if (!mounted) return;

    if (isSent) {
      Navigator.of(context).pop(true);

      return;
    }

    setState(() => _isSending = false);
    final texts = AppLocalizations.of(context);
    AppToast.show(
      context,
      title: texts.ingredientRequestFailed,
      message: texts.feedbackFailedMore,
    );
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final bottom =
        MediaQuery.paddingOf(context).bottom +
        MediaQuery.viewInsetsOf(context).bottom;

    return SingleChildScrollView(
      padding: .fromLTRB(
        AppSpacing.screenSide,
        AppSpacing.gap10,
        AppSpacing.screenSide,
        AppSpacing.gap22 + bottom,
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        mainAxisSize: .min,
        spacing: AppSpacing.gap14,
        children: [
          const SheetGrab(),
          Semantics(
            header: true,
            child: Text(
              widget.title ?? texts.ingredientRequestTitle,
              style: AppTypography.h2,
            ),
          ),
          IngredientRequestField(
            controller: _name,
            onSubmitted: _send,
            label: widget.label,
          ),
          // Rebuilds only the button while the user types.
          ValueListenableBuilder(
            valueListenable: _name,
            builder: (context, value, _) => FeedbackSendButton(
              isEnabled: value.text.trim().isNotEmpty && !_isSending,
              onTap: _send,
            ),
          ),
        ],
      ),
    );
  }
}
