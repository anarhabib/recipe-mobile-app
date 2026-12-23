import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/features/community/data/hidden_content.dart';
import 'package:nush/features/community/presentation/hidden_text.dart';
import 'package:nush/features/cooked/domain/entities/cooked_post.dart';
import 'package:nush/features/cooked/presentation/widgets/cooked_by_row.dart';
import 'package:nush/features/cooked/presentation/widgets/cooked_layout.dart';
import 'package:nush/features/cooked/presentation/widgets/cooked_photo.dart';

/// One photo on the page, with who cooked it and when. On the user's own it
/// also says why others don't see it, if they don't.
class CookedCard extends ConsumerWidget {
  const new({required this.post, required this.onMore, super.key});

  final CookedPost post;

  /// The button next to the name: a menu on the user's own photo, and a
  /// report on somebody else's.
  final Future<void> Function() onMore;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final mine = post.isMine ? ref.watch(hiddenContentProvider).value : null;
    final hidden = mine?[post.contentId];

    return GlassSurface(
      borderRadius: AppRadii.concentric(
        AppRadii.listCard,
        CookedLayout.cardInset,
      ),
      fill: colors.surface.withValues(alpha: AppGlass.meshCardFill),
      blurred: false,
      child: Padding(
        padding: const .all(CookedLayout.cardInset),
        child: Column(
          crossAxisAlignment: .stretch,
          spacing: AppSpacing.gap8,
          children: [
            ClipRRect(
              borderRadius: AppRadii.listCard,
              child: AspectRatio(
                aspectRatio: CookedLayout.photoShape,
                child: CookedPhoto(post: post),
              ),
            ),
            CookedByRow(post: post, onMore: () => unawaited(onMore())),
            if (hidden != null)
              Text(
                HiddenText.long(AppLocalizations.of(context), hidden),
                style: AppTypography.labelStrong.copyWith(color: colors.error),
              ),
          ],
        ),
      ),
    );
  }
}
