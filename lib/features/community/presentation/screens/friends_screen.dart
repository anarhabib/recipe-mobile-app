import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/glass_search_field.dart';
import 'package:mise/core/widgets/light_page.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/community/domain/services/profile_rules.dart';
import 'package:mise/features/community/presentation/widgets/found_people.dart';
import 'package:mise/features/community/presentation/widgets/invite_row.dart';
import 'package:mise/features/community/presentation/widgets/my_people.dart';
import 'package:mise/features/community/presentation/widgets/my_profile_row.dart';
import 'package:mise/features/community/presentation/widgets/need_account.dart';
import 'package:mise/features/food_ai/presentation/widgets/two_line_title.dart';
import 'package:mise/features/profile/data/account_store.dart';

/// Finding friends by name, and the people the user follows. The row at the
/// top opens the user's own public profile.
/// Design: `Friends` on the community canvas (`docs/DESIGN.md` §8).
class FriendsScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends ConsumerState<FriendsScreen> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final handle = ref.watch(accountStoreProvider.select((it) => it.handle));

    return LightPage(
      onBack: () => context.canPop()
          ? context.pop()
          : context.goNamed(AppRoute.profile.name),
      children: [
        RiseIn(
          child: TwoLineTitle(
            light: texts.friendsLight,
            bold: texts.friendsBold,
          ),
        ),
        if (handle == null)
          const RiseIn(order: 1, child: NeedAccount())
        else ...[
          RiseIn(
            order: 1,
            child: GlassSearchField(
              controller: _search,
              hint: texts.friendsSearch,
            ),
          ),
          RiseIn(
            order: 2,
            // Only the lists change while the user types.
            child: ValueListenableBuilder(
              valueListenable: _search,
              builder: (context, value, _) => _listsFor(value.text, handle),
            ),
          ),
        ],
      ],
    );
  }

  Widget _listsFor(String typed, String handle) {
    final query = typed.trim().replaceFirst('@', '').toLowerCase();
    if (query.length >= ProfileRules.minSearchLength) {
      return FoundPeople(query: query);
    }

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        MyProfileRow(handle: handle),
        InviteRow(handle: handle),
        const MyPeople(),
      ],
    );
  }
}
