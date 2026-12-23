import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/features/stories/presentation/providers/recipe_link.dart';
import 'package:mise/features/stories/presentation/providers/recipe_story_provider.dart';
import 'package:mise/features/stories/presentation/widgets/recipe_story_card.dart';
import 'package:mise/features/stories/presentation/widgets/share_link_button.dart';
import 'package:mise/features/stories/presentation/widgets/story_share_page.dart';

/// Shares the "Bunu sınamalısan" card of a recipe, from its page (roadmap
/// 3.11, `docs/DESIGN.md` §7).
class RecipeShareScreen extends ConsumerWidget {
  const new({required this.recipeId, super.key});

  final String recipeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final story = ref.watch(recipeStoryProvider(recipeId)).value;
    final languageCode = ref.watch(appLocaleProvider).languageCode;

    final link = recipeLinkOf(ref, recipeId);
    final dish = story?.dish.resolve(languageCode) ?? '';

    return StorySharePage(
      photo: story?.recipe.image,
      card: story == null
          ? null
          : RecipeStoryCard(story: story, languageCode: languageCode),
      cardName: dish,
      link: link,
      option: link == null || story == null
          ? null
          : ShareLinkButton(dish: dish, link: link),
      onClose: () => context.canPop()
          ? context.pop()
          : context.goNamed(AppRoute.discover.name),
    );
  }
}
