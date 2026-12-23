import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/even_grid.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/cooked/domain/entities/cooked_post.dart';
import 'package:nush/features/cooked/domain/entities/recipe_cooks.dart';
import 'package:nush/features/cooked/presentation/widgets/cooked_card.dart';
import 'package:nush/features/cooked/presentation/widgets/cooked_layout.dart';

/// How many people cooked the recipe, and the photos under each other: two
/// side by side on a wide screen.
class CooksPage extends StatelessWidget {
  const new({
    required this.cooks,
    required this.firstPostId,
    required this.onMore,
    super.key,
  });

  final RecipeCooks cooks;

  /// The photo that was tapped. The others keep their order after it.
  final int? firstPostId;
  final Future<void> Function(CookedPost post) onMore;

  List<CookedPost> get _posts => [
    ...cooks.posts.where((post) => post.id == firstPostId),
    ...cooks.posts.where((post) => post.id != firstPostId),
  ];

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap14,
      children: [
        RiseIn(
          child: Semantics(
            header: true,
            child: Text(
              cooks.count == 0
                  ? texts.cookedTitle
                  : texts.cookedCount(cooks.count),
              style: AppTypography.headlineBold,
            ),
          ),
        ),
        if (cooks.hasUnseen)
          RiseIn(
            order: 1,
            child: Text(texts.cookedOnlyFriends, style: AppTypography.body),
          ),
        LayoutBuilder(
          builder: (context, constraints) => EvenGrid(
            columns: constraints.maxWidth < CookedLayout.twoColumnsFrom ? 1 : 2,
            children: [
              for (final (index, post) in _posts.indexed)
                RiseIn(
                  key: ValueKey(post.id),
                  order: index + 2,
                  child: CookedCard(post: post, onMore: () => onMore(post)),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
