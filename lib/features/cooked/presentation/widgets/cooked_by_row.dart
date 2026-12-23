import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/utils/clock.dart';
import 'package:nush/core/widgets/glass_icon_button.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/community/presentation/open_author.dart';
import 'package:nush/features/community/presentation/shared_line.dart';
import 'package:nush/features/community/presentation/widgets/person_avatar.dart';
import 'package:nush/features/cooked/domain/entities/cooked_post.dart';
import 'package:nush/features/cooked/presentation/widgets/cooked_layout.dart';

/// Who cooked it and when, which opens their profile, and a button for
/// everything else.
class CookedByRow extends ConsumerWidget {
  const new({required this.post, required this.onMore, super.key});

  final CookedPost post;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final age = ref.watch(clockProvider)().difference(post.cookedAt);
    final line = texts.friendCardLine(
      post.handle,
      SharedLine.agoOf(texts, age),
    );

    return Row(
      spacing: AppSpacing.gap8,
      children: [
        Expanded(
          child: Pressable(
            onTap: () => unawaited(openAuthor(context, post.handle)),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: AppSpacing.tapTarget,
              ),
              child: Row(
                spacing: AppSpacing.gap10,
                children: [
                  PersonAvatar(person: post.author, size: CookedLayout.avatar),
                  Expanded(
                    child: Text(
                      line,
                      maxLines: 2,
                      overflow: .ellipsis,
                      style: AppTypography.labelStrong,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        GlassIconButton(
          icon: post.isMine ? Icons.more_horiz_rounded : Icons.flag_outlined,
          semanticLabel: post.isMine ? texts.authorMore : texts.report,
          onTap: onMore,
        ),
      ],
    );
  }
}
