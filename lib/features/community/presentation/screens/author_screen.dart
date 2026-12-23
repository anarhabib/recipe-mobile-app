import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/core/widgets/glass_icon_button.dart';
import 'package:nush/core/widgets/light_page.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/features/community/data/community_actions.dart';
import 'package:nush/features/community/data/people.dart';
import 'package:nush/features/community/domain/entities/author_profile.dart';
import 'package:nush/features/community/presentation/ask_report.dart';
import 'package:nush/features/community/presentation/say_community_failed.dart';
import 'package:nush/features/community/presentation/widgets/author_menu_sheet.dart';
import 'package:nush/features/community/presentation/widgets/author_page.dart';
import 'package:nush/features/community/presentation/widgets/author_problem.dart';
import 'package:nush/features/community/presentation/widgets/edit_profile_sheet.dart';
import 'package:nush/features/community/presentation/widgets/need_account.dart';
import 'package:nush/features/food_ai/presentation/widgets/two_line_title.dart';
import 'package:nush/features/profile/data/account_store.dart';

/// The public profile of the user called [handle]: who they are, a button to
/// follow them, and the recipes they share with followers. On the user's own
/// one, the name, the words and the photo can be changed.
/// Design: `AuthorProfile` on the community canvas (`docs/DESIGN.md` §8).
class AuthorScreen extends ConsumerWidget {
  const new({required this.handle, super.key});

  /// Without the @.
  final String handle;

  static void _back(BuildContext context) => context.canPop()
      ? context.pop()
      : context.goNamed(AppRoute.discover.name);

  Future<void> _more(
    BuildContext context,
    WidgetRef ref,
    AuthorProfile profile,
  ) async {
    final choice = await showAuthorMenu(context, profile.handle);
    if (choice == null || !context.mounted) return;

    switch (choice) {
      case .report:
        final isSent = await askReport(context, ref, authorId: profile.id);
        if (isSent && context.mounted) _back(context);
      case .block:
        await _block(context, ref, profile);
    }
  }

  Future<void> _block(
    BuildContext context,
    WidgetRef ref,
    AuthorProfile profile,
  ) async {
    final isDone = await ref.read(communityActionsProvider).block(profile.id);
    if (!context.mounted) return;
    if (!isDone) return sayCommunityFailed(context);

    final texts = AppLocalizations.of(context);
    AppToast.show(
      context,
      title: texts.authorBlocked,
      message: texts.authorBlockedMore,
    );
    _back(context);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    // The server shows people only to signed-in users. An invitation can open
    // this page before that.
    final isSignedIn = ref.watch(
      accountStoreProvider.select((account) => account.isSignedIn),
    );
    final author = isSignedIn ? ref.watch(authorProfileProvider(handle)) : null;
    final profile = author?.value;
    final isMe =
        ref.watch(accountStoreProvider.select((it) => it.handle)) == handle;

    return LightPage(
      // The cards stand side by side on a wide screen.
      maxWidth: double.infinity,
      onBack: () => _back(context),
      trailing: profile == null
          ? null
          : GlassIconButton(
              icon: isMe ? Icons.edit_outlined : Icons.more_horiz_rounded,
              semanticLabel: isMe ? texts.profileEdit : texts.authorMore,
              onTap: () => unawaited(
                isMe
                    ? showEditProfile(context, profile)
                    : _more(context, ref, profile),
              ),
            ),
      children: [
        if (profile != null)
          AuthorPage(profile: profile, isMe: isMe)
        else if (author == null)
          _Invitation(handle: handle)
        else if (author.hasError)
          AuthorProblem(
            isNotFound: author.error is NotFoundFailure,
            onRetry: () => ref.invalidate(authorProfileProvider(handle)),
          ),
      ],
    );
  }
}

/// In place of the profile while nobody is signed in: who it is, and the way
/// to an account.
class _Invitation extends StatelessWidget {
  const new({required this.handle});

  final String handle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap18,
      children: [
        RiseIn(
          child: TwoLineTitle(
            light: AppLocalizations.of(context).authorFollowThem,
            bold: '@$handle',
          ),
        ),
        const RiseIn(order: 1, child: NeedAccount()),
      ],
    );
  }
}
