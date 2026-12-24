import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/layout/app_layout.dart';
import 'package:nush/core/layout/window_size.dart';
import 'package:nush/core/widgets/content_width.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/core/widgets/two_pane.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/presentation/providers/discover_state.dart';
import 'package:nush/features/recipes/presentation/widgets/category_title.dart';
import 'package:nush/features/recipes/presentation/widgets/discover_deck.dart';
import 'package:nush/features/recipes/presentation/widgets/discover_more.dart';
import 'package:nush/features/recipes/presentation/widgets/goals_left_note.dart';
import 'package:nush/features/recipes/presentation/widgets/pantry_idea_row.dart';
import 'package:nush/features/recipes/presentation/widgets/swipe_layout.dart';

/// The picked category's title and deck. A wide screen shows more of the
/// category's recipes next to the deck.
class DiscoverPicks extends StatelessWidget {
  const new({
    required this.state,
    required this.languageCode,
    required this.onOpen,
    required this.onSeeAll,
    required this.section,
    this.above = 0,
    super.key,
  });

  final DiscoverState state;
  final String languageCode;
  final ValueChanged<Recipe> onOpen;
  final VoidCallback onSeeAll;

  /// The button that opens the sections, under the deck.
  final Widget section;

  /// The height of what stands over the title, besides the headline.
  final double above;

  @override
  Widget build(BuildContext context) {
    final isEmpty = state.shown.isEmpty && state.almostReady.isEmpty;
    final onSeeAll = isEmpty ? null : this.onSeeAll;
    final size = WindowSize.of(context);
    final room = _pageHeight(context) - above;
    if (size.isCompact) {
      return _deck(context, SwipeLayout.phoneCardHeight(room), onSeeAll);
    }

    final height = SwipeLayout.wideCardHeight(room);
    // One recipe alone is already in the deck.
    if (state.shown.length < 2) {
      return ContentWidth(
        maxWidth: AppLayout.deckMax,
        child: _deck(context, height, onSeeAll),
      );
    }

    return TwoPane(
      startFlex: size.isExpanded ? _deckFlex : 1,
      endFlex: size.isExpanded ? _moreFlex : 1,
      start: _deck(context, height, null),
      end: DiscoverMore(
        state: state,
        languageCode: languageCode,
        height: SwipeLayout.deckHeight(height),
        onOpen: onOpen,
        onSeeAll: onSeeAll,
      ),
    );
  }

  static double _pageHeight(BuildContext context) {
    final view = View.of(context);

    return MediaQuery.sizeOf(context).height -
        view.padding.top / view.devicePixelRatio -
        // Includes the tab bar when it is at the bottom.
        MediaQuery.paddingOf(context).bottom;
  }

  /// On a tablet the deck is a little narrower than the cards next to it.
  static const _deckFlex = 11;
  static const _moreFlex = 14;

  Widget _deck(BuildContext context, double height, VoidCallback? onSeeAll) {
    final texts = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        RiseIn(
          order: 1,
          child: CategoryTitle(
            title: CategoryTitle.textOf(texts, state, languageCode),
            onSeeAll: onSeeAll,
          ),
        ),
        if (state.category == .goals) GoalsLeftNote(left: state.left),
        DiscoverDeck(
          state: state,
          languageCode: languageCode,
          height: height,
          onOpen: onOpen,
          section: section,
        ),
        if (state.category == .pantry && state.pantryIds.isNotEmpty)
          const PantryIdeaRow(),
      ],
    );
  }
}
