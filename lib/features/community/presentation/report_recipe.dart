import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/features/community/domain/entities/friend_recipe.dart';
import 'package:mise/features/community/presentation/ask_report.dart';

/// Reports a friend's recipe from its page. Once it is sent, the page
/// closes: the user doesn't see that recipe any more.
Future<void> reportRecipe(
  BuildContext context,
  WidgetRef ref,
  FriendRecipe post,
) async {
  final isSent = await askReport(
    context,
    ref,
    authorId: post.authorId,
    recipeId: post.recipe.id,
  );
  if (!isSent || !context.mounted) return;

  context.canPop() ? context.pop() : context.goNamed(AppRoute.discover.name);
}
