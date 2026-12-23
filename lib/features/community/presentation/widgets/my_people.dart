import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/features/community/data/people.dart';
import 'package:nush/features/community/domain/entities/people_list.dart';
import 'package:nush/features/community/presentation/widgets/follow_button.dart';
import 'package:nush/features/community/presentation/widgets/people_column.dart';
import 'package:nush/features/community/presentation/widgets/unblock_button.dart';
import 'package:nush/features/recipes/presentation/widgets/small_choice_pill.dart';

/// Whom the user follows, who follows them, and whom they blocked: one of
/// the three at a time.
class MyPeople extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<MyPeople> createState() => _MyPeopleState();
}

class _MyPeopleState extends ConsumerState<MyPeople> {
  PeopleList _list = .following;

  static String _nameOf(AppLocalizations texts, PeopleList list) {
    return switch (list) {
      .following => texts.friendsFollowing,
      .followers => texts.friendsFollowers,
      .blocked => texts.friendsBlocked,
    };
  }

  static String _emptyOf(AppLocalizations texts, PeopleList list) {
    return switch (list) {
      .following => texts.friendsNobodyFollowing,
      .followers => texts.friendsNobodyFollowers,
      .blocked => texts.friendsNobodyBlocked,
    };
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final isBlocked = _list == .blocked;

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap10,
      children: [
        Wrap(
          spacing: AppSpacing.gap6,
          children: [
            for (final list in PeopleList.values)
              SmallChoicePill(
                name: _nameOf(texts, list),
                isSelected: list == _list,
                onTap: () => setState(() => _list = list),
              ),
          ],
        ),
        PeopleColumn(
          key: ValueKey(_list),
          people: ref.watch(peopleProvider(_list)),
          emptyText: _emptyOf(texts, _list),
          emptyIcon: isBlocked ? Icons.block_rounded : Icons.group_outlined,
          actionOf: (person) => isBlocked
              ? UnblockButton(person: person)
              : FollowButton(person: person),
          onRetry: () => ref.invalidate(peopleProvider(_list)),
          opensProfiles: !isBlocked,
        ),
      ],
    );
  }
}
