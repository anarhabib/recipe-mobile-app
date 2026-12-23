import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/features/community/domain/entities/author_profile.dart';
import 'package:nush/features/community/presentation/widgets/author_numbers.dart';
import 'package:nush/features/community/presentation/widgets/community_layout.dart';
import 'package:nush/features/community/presentation/widgets/person_avatar.dart';
import 'package:nush/features/profile/presentation/widgets/profile_layout.dart';

/// Who the profile is about: the photo, the name, a few words and three
/// numbers. [avatar] takes the place of the photo, such as a button on the
/// user's own profile.
class AuthorHeader extends StatelessWidget {
  const new({required this.profile, this.avatar, super.key});

  final AuthorProfile profile;
  final Widget? avatar;

  @override
  Widget build(BuildContext context) {
    final person = profile.person;
    final bio = profile.bio ?? '';

    return Column(
      children: [
        avatar ?? PersonAvatar(person: person, size: ProfileLayout.avatar),
        const SizedBox(height: AppSpacing.gap10),
        Semantics(
          header: true,
          child: Text(
            person.title,
            style: AppTypography.h1,
            textAlign: .center,
            maxLines: 2,
            overflow: .ellipsis,
          ),
        ),
        // Ink, not muted: a strong glow is behind them.
        if (person.displayName != null)
          Text('@${person.handle}', style: AppTypography.label),
        if (bio.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.gap10),
          ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: CommunityLayout.bioWidth,
            ),
            child: Text(bio, style: AppTypography.body, textAlign: .center),
          ),
        ],
        const SizedBox(height: AppSpacing.gap18),
        AuthorNumbers(profile: profile),
      ],
    );
  }
}
