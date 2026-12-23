import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/core/widgets/light_sheet.dart';
import 'package:nush/features/community/data/community_actions.dart';
import 'package:nush/features/community/domain/entities/report.dart';
import 'package:nush/features/community/domain/entities/report_reason.dart';
import 'package:nush/features/community/presentation/widgets/report_sheet.dart';

/// Asks what is wrong and sends it to us. Without a [recipeId] it is about
/// the profile. Gives true when it arrived, which a toast says too: then the
/// user doesn't see it any more. [thanks] says so in other words than for a
/// recipe.
Future<bool> askReport(
  BuildContext context,
  WidgetRef ref, {
  required String authorId,
  String recipeId = Report.wholeProfile,
  String? thanks,
}) async {
  final isProfile = recipeId == Report.wholeProfile;
  final actions = ref.read(communityActionsProvider);

  final isSent = await showLightSheet<bool>(
    context,
    ReportSheet(
      reasons: isProfile ? ReportReason.forProfiles : ReportReason.values,
      onSend: (reason, note) => actions.report(
        Report(
          authorId: authorId,
          recipeId: recipeId,
          reason: reason,
          note: note,
        ),
      ),
    ),
  );
  if (isSent != true || !context.mounted) return false;

  final texts = AppLocalizations.of(context);
  AppToast.show(
    context,
    title: texts.reportThanks,
    message: switch (thanks) {
      final thanks? => thanks,
      null when isProfile => texts.reportProfileThanksMore,
      null => texts.reportThanksMore,
    },
  );

  return true;
}
