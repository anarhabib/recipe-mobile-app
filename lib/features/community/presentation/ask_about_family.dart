import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/core/widgets/ask_sheet.dart';
import 'package:nush/features/community/data/family_actions.dart';
import 'package:nush/features/community/data/repositories/family_repository_provider.dart';
import 'package:nush/features/community/domain/entities/family_invite.dart';
import 'package:nush/features/community/domain/services/family_rules.dart';
import 'package:nush/features/community/presentation/say_community_failed.dart';

/// Looks up the family behind [code], asks, and joins it. A toast says when
/// the code doesn't work.
Future<void> askToJoinFamily(
  BuildContext context,
  WidgetRef ref,
  String code,
) async {
  // The page may be gone when the answer comes.
  final actions = ref.read(familyActionsProvider);
  final found = await ref.read(familyRepositoryProvider).invite(code);
  if (!context.mounted) return;

  switch (found) {
    case Err(failure: NotFoundFailure()):
      _sayCodeFailed(context);
    case Err():
      sayCommunityFailed(context);
    case Ok(value: FamilyInvite(isFull: true)):
      _sayFull(context);
    case Ok(value: final invite):
      if (!await _wantsToJoin(context, invite)) return;

      final joined = await actions.join(code);
      if (joined is! Ok && context.mounted) sayCommunityFailed(context);
  }
}

Future<bool> _wantsToJoin(BuildContext context, FamilyInvite invite) async {
  final texts = AppLocalizations.of(context);
  final isSure = await showAskSheet(
    context,
    title: texts.familyJoinTitle(invite.name),
    text: texts.familyJoinText(invite.ownerHandle, invite.memberCount),
    mainLabel: texts.familyJoin,
    quietLabel: texts.familyNotNow,
  );

  return isSure ?? false;
}

void _sayCodeFailed(BuildContext context) {
  final texts = AppLocalizations.of(context);
  AppToast.show(
    context,
    title: texts.familyCodeFailed,
    message: texts.familyCodeFailedMore,
  );
}

void _sayFull(BuildContext context) {
  final texts = AppLocalizations.of(context);
  AppToast.show(
    context,
    title: texts.familyFull,
    message: texts.familyFullMore(FamilyRules.maxMembers),
  );
}

/// Asks before the user leaves their family. Gives false only when the
/// server couldn't be reached.
Future<bool> askToLeaveFamily(BuildContext context, WidgetRef ref) async {
  final actions = ref.read(familyActionsProvider);
  final texts = AppLocalizations.of(context);
  final isSure = await showAskSheet(
    context,
    title: texts.familyLeaveTitle,
    text: texts.familyLeaveText,
    mainLabel: texts.familyLeave,
    quietLabel: texts.cancel,
  );

  return isSure != true || await actions.leave() is Ok;
}
