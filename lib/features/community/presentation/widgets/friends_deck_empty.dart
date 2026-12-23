import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/empty_note.dart';
import 'package:mise/features/community/data/people.dart';
import 'package:mise/features/community/domain/entities/people_list.dart';
import 'package:mise/features/community/presentation/widgets/need_account.dart';
import 'package:mise/features/profile/data/account_store.dart';

/// In place of the friends' deck while it is empty: what is missing, and a
/// button to the next step.
class FriendsDeckEmpty extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasHandle = ref.watch(
      accountStoreProvider.select((account) => account.handle != null),
    );
    if (!hasHandle) return const NeedAccount();

    final texts = AppLocalizations.of(context);
    final following = ref.watch(peopleProvider(PeopleList.following)).value;

    return EmptyNote(
      icon: Icons.group_outlined,
      text: following?.isEmpty ?? false
          ? texts.friendsDeckNobody
          : texts.friendsDeckEmpty,
      actionLabel: texts.friendsFind,
      onAction: () => unawaited(context.pushNamed(AppRoute.friends.name)),
    );
  }
}
