import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/content_width.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/community/data/hidden_content.dart';
import 'package:nush/features/community/data/people.dart';
import 'package:nush/features/community/domain/entities/author_profile.dart';
import 'package:nush/features/community/domain/entities/report.dart';
import 'package:nush/features/community/presentation/hidden_text.dart';
import 'package:nush/features/community/presentation/widgets/author_header.dart';
import 'package:nush/features/community/presentation/widgets/author_recipes.dart';
import 'package:nush/features/community/presentation/widgets/follow_button.dart';
import 'package:nush/features/community/presentation/widgets/need_account.dart';
import 'package:nush/features/community/presentation/widgets/person_avatar.dart';
import 'package:nush/features/community/presentation/widgets/profile_badges.dart';
import 'package:nush/features/profile/data/account_store.dart';
import 'package:nush/features/profile/presentation/change_avatar.dart';
import 'package:nush/features/profile/presentation/widgets/avatar_button.dart';
import 'package:nush/features/profile/presentation/widgets/profile_layout.dart';

/// Everything on a loaded profile.
class AuthorPage extends ConsumerWidget {
  const new({required this.profile, required this.isMe, super.key});

  final AuthorProfile profile;
  final bool isMe;

  Future<void> _changePhoto(BuildContext context, WidgetRef ref) async {
    await changeAvatar(context, ref);
    if (context.mounted) {
      ref.invalidate(authorProfileProvider(profile.handle));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasHandle = ref.watch(
      accountStoreProvider.select((account) => account.handle != null),
    );

    // Empty on somebody else's profile: one that is hidden can't be opened.
    final mine = isMe ? ref.watch(hiddenContentProvider).value : null;
    final hidden = mine?[Report.wholeProfile];

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap18,
      children: [
        ContentWidth(
          child: RiseIn(
            child: AuthorHeader(
              profile: profile,
              avatar: isMe
                  ? AvatarButton(
                      avatar: PersonAvatar(
                        person: profile.person,
                        size: ProfileLayout.avatar,
                      ),
                      hasPhoto: profile.photo != null,
                      onTap: () => _changePhoto(context, ref),
                    )
                  : null,
            ),
          ),
        ),
        if (hidden != null)
          RiseIn(
            order: 1,
            child: Text(
              HiddenText.long(AppLocalizations.of(context), hidden),
              textAlign: .center,
              style: AppTypography.labelStrong.copyWith(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ),
        if (!isMe)
          ContentWidth(
            child: RiseIn(
              order: 1,
              child: hasHandle
                  ? FollowButton(person: profile.person, isWide: true)
                  : const NeedAccount(),
            ),
          ),
        ProfileBadges(profile: profile),
        AuthorRecipes(profile: profile, isMe: isMe),
      ],
    );
  }
}
