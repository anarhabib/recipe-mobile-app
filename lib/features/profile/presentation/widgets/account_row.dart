import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/features/profile/data/account_store.dart';
import 'package:nush/features/profile/domain/entities/account_state.dart';
import 'package:nush/features/profile/presentation/widgets/profile_link_row.dart';

/// The row on Profile that offers to log in, or asks for what the account
/// still misses, such as the `@name`.
class AccountRow extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final account = ref.watch(accountStoreProvider);

    return ProfileLinkRow(
      icon: Icons.person_outline,
      iconColor: Theme.of(context).colorScheme.primary,
      title: texts.account,
      detail: _detail(account, texts),
      onTap: () => unawaited(context.pushNamed(_page(account).name)),
    );
  }

  static String _detail(AccountState account, AppLocalizations texts) {
    if (!account.isSignedIn) return texts.accountLogIn;
    if (account.needsNewPassword) return texts.newPasswordTitle;

    return texts.accountPickName;
  }

  static AppRoute _page(AccountState account) {
    if (!account.isSignedIn) return AppRoute.signIn;
    if (account.needsNewPassword) return AppRoute.newPassword;

    return AppRoute.account;
  }
}
