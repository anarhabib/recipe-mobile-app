import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/community/data/family_actions.dart';
import 'package:mise/features/community/domain/entities/family_member.dart';
import 'package:mise/features/community/presentation/open_author.dart';
import 'package:mise/features/community/presentation/say_community_failed.dart';
import 'package:mise/features/community/presentation/widgets/family_member_sheet.dart';
import 'package:mise/features/community/presentation/widgets/family_member_tile.dart';

/// The members as round photos. A tap opens the profile; the owner can also
/// remove somebody.
class FamilyMembers extends ConsumerWidget {
  const new({
    required this.members,
    required this.myId,
    required this.canRemove,
    super.key,
  });

  final List<FamilyMember> members;
  final String? myId;
  final bool canRemove;

  Future<void> _open(
    BuildContext context,
    WidgetRef ref,
    FamilyMember member,
  ) async {
    final person = member.person;
    if (!canRemove || person.id == myId) {
      return await openAuthor(context, person.handle);
    }

    final actions = ref.read(familyActionsProvider);
    final choice = await showFamilyMemberSheet(context, person);
    if (choice == null || !context.mounted) return;

    switch (choice) {
      case .profile:
        await openAuthor(context, person.handle);
      case .remove:
        final result = await actions.remove(person.id);
        if (result is! Ok && context.mounted) sayCommunityFailed(context);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Wrap(
      spacing: AppSpacing.gap8,
      runSpacing: AppSpacing.gap12,
      children: [
        for (final member in members)
          FamilyMemberTile(
            key: ValueKey(member.person.id),
            member: member,
            isMe: member.person.id == myId,
            onTap: () => unawaited(_open(context, ref, member)),
          ),
      ],
    );
  }
}
