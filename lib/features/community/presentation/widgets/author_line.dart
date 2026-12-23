import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/utils/clock.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/community/data/friend_cards.dart';
import 'package:nush/features/community/presentation/open_author.dart';
import 'package:nush/features/community/presentation/shared_line.dart';
import 'package:nush/features/community/presentation/widgets/community_layout.dart';
import 'package:nush/features/community/presentation/widgets/person_avatar.dart';

/// Who shared the recipe with [recipeId] and when. A tap opens their
/// profile. Nothing for a recipe that isn't a friend's.
class AuthorLine extends ConsumerWidget {
  const new({required this.recipeId, super.key});

  final String recipeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final post = ref.watch(friendPostProvider(recipeId));
    if (post == null) return const SizedBox.shrink();

    final line = SharedLine.textOf(
      AppLocalizations.of(context),
      post,
      ref.watch(clockProvider)(),
    );

    return Pressable(
      onTap: () => unawaited(openAuthor(context, post.handle)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
        child: Row(
          spacing: AppSpacing.gap8,
          children: [
            PersonAvatar(person: post.author, size: CommunityLayout.lineAvatar),
            Flexible(
              child: Text(
                line,
                maxLines: 1,
                overflow: .ellipsis,
                style: AppTypography.captionStrong,
              ),
            ),
            const Icon(Icons.chevron_right_rounded),
          ],
        ),
      ),
    );
  }
}
