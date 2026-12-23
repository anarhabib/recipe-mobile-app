import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/section_title.dart';
import 'package:mise/core/widgets/sheet_grab.dart';
import 'package:mise/features/community/domain/entities/report.dart';
import 'package:mise/features/community/domain/entities/report_reason.dart';
import 'package:mise/features/community/presentation/report_labels.dart';
import 'package:mise/features/community/presentation/say_community_failed.dart';
import 'package:mise/features/community/presentation/widgets/profile_text_field.dart';
import 'package:mise/features/community/presentation/widgets/report_reason_row.dart';
import 'package:mise/features/recipes/presentation/widgets/feedback_send_button.dart';

/// Asks what is wrong: one of the [reasons] and, if the user wants, a few
/// words. Pops with true once it is sent. When sending fails it stays open,
/// so nothing that was written is lost.
/// Design: "Report sheet" in `docs/DESIGN.md` §8.
class ReportSheet extends StatefulWidget {
  const new({required this.reasons, required this.onSend, super.key});

  final List<ReportReason> reasons;

  /// Sends the report and says whether it arrived.
  final Future<bool> Function(ReportReason reason, String note) onSend;

  @override
  State<ReportSheet> createState() => _ReportSheetState();
}

class _ReportSheetState extends State<ReportSheet> {
  final _note = TextEditingController();
  ReportReason? _reason;
  var _isSending = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final reason = _reason;
    if (reason == null || _isSending) return;

    setState(() => _isSending = true);
    final isSent = await widget.onSend(reason, _note.text.trim());
    if (!mounted) return;
    if (isSent) return Navigator.of(context).pop(true);

    setState(() => _isSending = false);
    sayCommunityFailed(context);
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    // The sheet stays above the keyboard.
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
        spacing: AppSpacing.gap10,
        children: [
          const SheetGrab(),
          SectionTitle(texts.reportTitle),
          for (final reason in widget.reasons)
            ReportReasonRow(
              label: ReportLabels.of(texts, reason),
              isSelected: reason == _reason,
              onTap: () => setState(() => _reason = reason),
            ),
          ProfileTextField(
            controller: _note,
            label: texts.feedbackNote,
            hint: texts.reportNoteHint,
            maxLength: Report.maxNoteLength,
            maxLines: ProfileTextField.bioLines,
          ),
          FeedbackSendButton(
            isEnabled: _reason != null && !_isSending,
            onTap: _send,
          ),
        ],
      ),
    );
  }
}
