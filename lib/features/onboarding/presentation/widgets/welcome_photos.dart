import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/features/onboarding/presentation/providers/welcome_recipes.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_shade.dart';
import 'package:mise/features/recipes/domain/entities/recipe.dart';

/// The full-screen dish photos behind Welcome, with a dark shade so the
/// white text on them stays readable. Each page's photo fades in over the
/// last one while the pages are swiped (animation 2). Until the photos have
/// loaded, the screen stays dark.
class WelcomePhotos extends ConsumerWidget {
  const new({required this.pages, required this.openPage, super.key});

  final PageController pages;

  /// The page that is open. Screen readers hear only its dish.
  final int openPage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipes = ref.watch(welcomeRecipesProvider).value ?? const [];
    final language = ref.watch(appLocaleProvider).languageCode;

    return Stack(
      fit: .expand,
      children: [
        for (final (index, recipe) in recipes.indexed)
          ExcludeSemantics(
            excluding: index != openPage,
            child: AnimatedBuilder(
              animation: pages,
              builder: (context, photo) => Opacity(
                opacity: (_place - index + 1).clamp(0, 1),
                child: photo,
              ),
              child: _Photo(recipe: recipe, language: language),
            ),
          ),
        const WelcomeShade(),
      ],
    );
  }

  /// Where the pages are right now, such as 0.5 between the first two.
  double get _place {
    final isReady = pages.hasClients && pages.position.haveDimensions;

    return isReady ? pages.page ?? 0 : 0;
  }
}

class _Photo extends StatelessWidget {
  const new({required this.recipe, required this.language});

  final Recipe? recipe;
  final String language;

  @override
  Widget build(BuildContext context) {
    final image = recipe?.image;
    if (image == null) return const SizedBox.shrink();

    return Semantics(
      image: true,
      label: recipe?.title.resolve(language),
      child: Image.asset(
        image,
        fit: .cover,
        gaplessPlayback: true,
        excludeFromSemantics: true,
        errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
      ),
    );
  }
}
