import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/community/domain/entities/family_member.dart';
import 'package:mise/features/community/presentation/widgets/community_layout.dart';
import 'package:mise/features/community/presentation/widgets/person_avatar.dart';

/// A member's round photo with the name under it.
class FamilyMemberTile extends StatelessWidget {
  const new({
    required this.member,
    required this.isMe,
    required this.onTap,
    super.key,
  });

  final FamilyMember member;
  final bool isMe;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Pressable(
      onTap: onTap,
      child: SizedBox(
        width: CommunityLayout.memberWidth,
        child: Column(
          children: [
            PersonAvatar(
              person: member.person,
              size: CommunityLayout.memberAvatar,
            ),
            const SizedBox(height: AppSpacing.gap6),
            Text(
              isMe ? texts.familyMe : member.person.title,
              maxLines: 1,
              overflow: .ellipsis,
              style: AppTypography.captionStrong,
            ),
            if (member.isOwner)
              Text(
                texts.familyOwner,
                maxLines: 1,
                overflow: .ellipsis,
                style: AppTypography.caption.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
