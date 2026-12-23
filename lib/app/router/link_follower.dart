import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:nush/app/router/app_router.dart';
import 'package:nush/core/links/incoming_links.dart';
import 'package:nush/core/links/link_path.dart';
import 'package:nush/features/profile/data/account_store.dart';
import 'package:nush/features/profile/domain/entities/account_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'link_follower.g.dart';

/// Opens the pages that links from our website lead to, above the page that
/// is open.
///
/// Someone who is invited often has no account yet, and making one leads to
/// Profile. So an invitation is remembered and opens again once they have
/// picked their `@name`.
@Riverpod(keepAlive: true)
class LinkFollower extends _$LinkFollower {
  /// The start of the paths that are of use only with an account.
  static const _forAccounts = ['/u/', '/family/join/'];

  String? _waiting;

  @override
  void build() {
    final links = ref.watch(incomingLinksProvider)().listen(_follow);
    ref
      ..onDispose(() => unawaited(links.cancel()))
      ..listen(accountStoreProvider, _onAccount);
  }

  void _follow(Uri link) {
    final path = LinkPath.of(link);
    if (path == null) return;

    final hasName = ref.read(accountStoreProvider).handle != null;
    final needsName = _forAccounts.any(path.startsWith);
    _waiting = needsName && !hasName ? path : null;
    _open(path);
  }

  void _onAccount(AccountState? before, AccountState now) {
    final path = _waiting;
    if (path == null || now.handle == null) return;

    _waiting = null;
    _open(path);
  }

  /// After the next frame: by then the router has its first page, and the
  /// page where the name was picked is closed.
  void _open(String path) {
    WidgetsBinding.instance
      ..addPostFrameCallback((_) {
        final router = ref.read(appRouterProvider);
        final pages = router.routerDelegate.currentConfiguration;
        if (pages.isNotEmpty && pages.last.matchedLocation == path) return;

        unawaited(router.push(path));
      })
      ..ensureVisualUpdate();
  }
}
