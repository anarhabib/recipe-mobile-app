import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/errors/account_problem.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/core/widgets/light_page.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/profile/data/account_store.dart';
import 'package:mise/features/profile/data/repositories/account_repository_provider.dart';
import 'package:mise/features/profile/domain/entities/account_state.dart';
import 'package:mise/features/profile/presentation/back_to_profile.dart';
import 'package:mise/features/profile/presentation/change_avatar.dart';
import 'package:mise/features/profile/presentation/widgets/account_button.dart';
import 'package:mise/features/profile/presentation/widgets/account_glass_button.dart';
import 'package:mise/features/profile/presentation/widgets/account_problem_note.dart';
import 'package:mise/features/profile/presentation/widgets/account_text_link.dart';
import 'package:mise/features/profile/presentation/widgets/delete_account_sheet.dart';
import 'package:mise/features/profile/presentation/widgets/user_header.dart';

/// Who is signed in, with logging out and deleting the account.
class AccountScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends ConsumerState<AccountScreen> {
  var _isDeleting = false;

  @override
  void initState() {
    super.initState();
    // Without a profile, such as after a sign-in with a bad connection, the
    // page tries again.
    if (ref.read(accountStoreProvider).profile == null) {
      unawaited(
        Future.microtask(ref.read(accountStoreProvider.notifier).refresh),
      );
    }
  }

  Future<void> _delete() async {
    if (_isDeleting || !await showDeleteAccountSheet(context)) return;
    if (!mounted) return;

    setState(() => _isDeleting = true);
    final result = await ref
        .read(accountStoreProvider.notifier)
        .deleteAccount();
    // When it worked, the user is signed out and [_close] does the rest.
    if (!mounted || result is! Err<void>) return;

    setState(() => _isDeleting = false);
    final texts = AppLocalizations.of(context);
    final problem = AccountProblem.of(result.failure);
    AppToast.show(
      context,
      title: texts.accountError,
      message: AccountProblemNote.textOf(problem, texts),
    );
  }

  void _logOut() {
    if (_isDeleting) return;

    unawaited(ref.read(accountRepositoryProvider).logOut());
  }

  /// Closes the page once nobody is signed in any more.
  void _close(AccountState? before, AccountState now) {
    if (now.isSignedIn || !(before?.isSignedIn ?? false)) return;

    if (_isDeleting) {
      final texts = AppLocalizations.of(context);
      AppToast.show(
        context,
        title: texts.accountDeleted,
        message: texts.accountDeletedMore,
      );
    }
    backToProfile(context);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(accountStoreProvider, _close);

    final texts = AppLocalizations.of(context);
    final account = ref.watch(accountStoreProvider);

    return LightPage(
      onBack: () => backToProfile(context),
      children: [
        RiseIn(
          child: UserHeader(
            account: account,
            showsEmail: true,
            onPhoto: account.profile == null
                ? null
                : () => changeAvatar(context, ref),
          ),
        ),
        if (account.needsHandle)
          RiseIn(
            order: 1,
            child: AccountButton(
              label: texts.accountPickName,
              onTap: () =>
                  unawaited(context.pushNamed(AppRoute.pickHandle.name)),
            ),
          ),
        RiseIn(
          key: const ValueKey('log out'),
          order: 2,
          child: AccountGlassButton(label: texts.accountLogOut, onTap: _logOut),
        ),
        RiseIn(
          key: const ValueKey('delete'),
          order: 3,
          child: AccountTextLink(
            label: texts.accountDelete,
            onTap: () => unawaited(_delete()),
          ),
        ),
      ],
    );
  }
}
