import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/community/domain/entities/person.dart';
import 'package:nush/features/community/presentation/open_author.dart';
import 'package:nush/features/community/presentation/widgets/community_layout.dart';
import 'package:nush/features/community/presentation/widgets/person_avatar.dart';

/// One person in a list. A tap opens their profile, and [action] is a button
/// next to the name, such as Follow.
class PersonRow extends StatelessWidget {
  const new({
    required this.person,
    required this.action,
    this.detail,
    this.opensProfile = true,
    super.key,
  });

  final Person person;
  final Widget action;

  /// Under the name. Null for the `@name`.
  final String? detail;

  /// False for somebody blocked: their profile can't be opened.
  final bool opensProfile;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final who = _Who(
      person: person,
      detail:
          detail ?? (person.displayName == null ? null : '@${person.handle}'),
    );

    return GlassSurface(
      borderRadius: CommunityLayout.rowRadius,
      fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
      blurred: false,
      child: Padding(
        padding: const .all(CommunityLayout.rowInset),
        child: Row(
          spacing: AppSpacing.gap12,
          children: [
            Expanded(
              child: opensProfile
                  ? Pressable(
                      onTap: () =>
                          unawaited(openAuthor(context, person.handle)),
                      pressedScale: CommunityLayout.rowPressedScale,
                      child: who,
                    )
                  : who,
            ),
            action,
          ],
        ),
      ),
    );
  }
}

class _Who extends StatelessWidget {
  const new({required this.person, required this.detail});

  final Person person;
  final String? detail;

  @override
  Widget build(BuildContext context) {
    final detail = this.detail;

    return Row(
      spacing: AppSpacing.gap12,
      children: [
        PersonAvatar(person: person, size: CommunityLayout.rowAvatar),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                person.title,
                maxLines: 1,
                overflow: .ellipsis,
                style: AppTypography.titleSmall,
              ),
              if (detail != null)
                Text(
                  detail,
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: AppTypography.caption.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
