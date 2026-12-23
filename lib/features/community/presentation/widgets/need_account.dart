import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/ink_pill_button.dart';
import 'package:nush/features/profile/data/account_store.dart';

/// Says that something, such as following friends, needs an account with a
/// `@name`, with a button to the step that is missing.
class NeedAccount extends ConsumerWidget {
  const new({this.text, super.key});

  /// Why it is needed. Null says that following needs it.
  final String? text;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final isSignedIn = ref.watch(accountStoreProvider).isSignedIn;
    final page = isSignedIn ? AppRoute.pickHandle : AppRoute.signIn;

    return Column(
      crossAxisAlignment: .start,
      spacing: AppSpacing.gap18,
      children: [
        Text(text ?? texts.friendsNeedAccount, style: AppTypography.body),
        InkPillButton(
          label: isSignedIn ? texts.accountPickName : texts.accountLogIn,
          onTap: () => unawaited(context.pushNamed(page.name)),
        ),
      ],
    );
  }
}
