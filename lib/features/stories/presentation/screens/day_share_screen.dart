import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/utils/today.dart';
import 'package:mise/core/widgets/blur_swap.dart';
import 'package:mise/core/widgets/switch_row.dart';
import 'package:mise/features/stories/domain/entities/day_story.dart';
import 'package:mise/features/stories/presentation/providers/day_story_provider.dart';
import 'package:mise/features/stories/presentation/widgets/day_story_card.dart';
import 'package:mise/features/stories/presentation/widgets/story_share_page.dart';

/// Shares the "Bugünkü nəticə" card of a day, from the Diary's ring card
/// (roadmap 3.10, `docs/DESIGN.md` §7).
class DayShareScreen extends ConsumerStatefulWidget {
  const new({required this.day, super.key});

  /// Null means today.
  final DateTime? day;

  @override
  ConsumerState<DayShareScreen> createState() => _DayShareScreenState();
}

class _DayShareScreenState extends ConsumerState<DayShareScreen> {
  /// Off, only the protein is shared.
  bool _showsCalories = true;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final today = ref.watch(todayProvider);
    final day = widget.day ?? today;
    final story = ref.watch(dayStoryProvider(day)).value;

    return StorySharePage(
      photo: story?.photo,
      card: story == null ? null : _card(story),
      cardName: texts.storyDayResult,
      option: SwitchRow(
        icon: Icons.local_fire_department_outlined,
        title: texts.shareShowCalories,
        detail: texts.shareShowCaloriesMore,
        isOn: _showsCalories,
        onTap: () => setState(() => _showsCalories = !_showsCalories),
      ),
      onClose: () => context.canPop()
          ? context.pop()
          : context.goNamed(AppRoute.diary.name),
    );
  }

  Widget _card(DayStory story) {
    return BlurSwap(
      child: DayStoryCard(
        key: ValueKey(_showsCalories),
        story: story,
        showsCalories: _showsCalories,
        languageCode: ref.watch(appLocaleProvider).languageCode,
      ),
    );
  }
}
