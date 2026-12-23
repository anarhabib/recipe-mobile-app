import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/cooked/domain/entities/cooked_post.dart';
import 'package:nush/features/cooked/presentation/open_cooks.dart';
import 'package:nush/features/cooked/presentation/widgets/cooked_tile.dart';

/// The photos of a recipe's cooks, side by side. A tap on one opens them all.
class CookedPhotoRow extends StatelessWidget {
  const new({required this.recipeId, required this.posts, super.key});

  final String recipeId;
  final List<CookedPost> posts;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: .horizontal,
      clipBehavior: .none,
      child: Row(
        spacing: AppSpacing.gap8,
        children: [
          for (final (index, post) in posts.indexed)
            RiseIn(
              key: ValueKey(post.id),
              order: index + 1,
              child: CookedTile(
                post: post,
                onTap: () => unawaited(
                  openCooks(context, recipeId, firstPostId: post.id),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
