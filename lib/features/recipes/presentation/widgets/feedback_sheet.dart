import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/l10n/recipe_labels.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/core/widgets/choice_chip_row.dart';
import 'package:mise/core/widgets/sheet_grab.dart';
import 'package:mise/features/recipes/domain/entities/feedback_kind.dart';
import 'package:mise/features/recipes/presentation/widgets/feedback_note_field.dart';
import 'package:mise/features/recipes/presentation/widgets/feedback_send_button.dart';

/// Asks what the user thinks of [dish]: one of the [FeedbackKind]s and, if
/// they want, a few words. Pops with true once it is sent. When sending
/// fails it stays open, so nothing that was written is lost.
class FeedbackSheet extends StatefulWidget {
  const new({required this.dish, required this.onSend, super.key});

  final String dish;

  /// Sends the feedback and says whether it arrived.
  final Future<bool> Function(FeedbackKind kind, String note) onSend;

  @override
  State<FeedbackSheet> createState() => _FeedbackSheetState();
}

class _FeedbackSheetState extends State<FeedbackSheet> {
  final _note = TextEditingController();
  FeedbackKind? _kind;
  bool _isSending = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final kind = _kind;
    if (kind == null || _isSending) return;

    setState(() => _isSending = true);
    final isSent = await widget.onSend(kind, _note.text);
    if (!mounted) return;

    if (isSent) {
      Navigator.of(context).pop(true);

      return;
    }

    setState(() => _isSending = false);
    final texts = AppLocalizations.of(context);
    AppToast.show(
      context,
      title: texts.feedbackFailed,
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
            child: Text(texts.feedbackTitle, style: AppTypography.h2),
          ),
          Text(widget.dish, style: AppTypography.body),
          ChoiceChipRow(
            count: FeedbackKind.values.length,
            // -1 while nothing is picked.
            selectedIndex: _kind?.index ?? -1,
            onSelected: (index) =>
                setState(() => _kind = FeedbackKind.values[index]),
            chipBuilder: (context, index, color) => Text(
              RecipeLabels.feedbackKind(texts, FeedbackKind.values[index]),
              style: AppTypography.label.copyWith(color: color),
            ),
          ),
          FeedbackNoteField(controller: _note),
          FeedbackSendButton(
            isEnabled: _kind != null && !_isSending,
            onTap: _send,
          ),
        ],
      ),
    );
  }
}
