import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_icon_button.dart';
import 'package:nush/core/widgets/goal_weeks_badge.dart';
import 'package:nush/features/nutrition/data/goal_weeks_done.dart';
import 'package:nush/features/profile/data/account_store.dart';
import 'package:nush/features/profile/presentation/change_avatar.dart';
import 'package:nush/features/profile/presentation/widgets/user_header.dart';

/// The top of Profile: the user's photo and name with a button to the
/// account, or the title when nobody is signed in. The badge for full weeks
/// is on both.
class ProfileTop extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final account = ref.watch(accountStoreProvider);
    final weeks = GoalWeeksBadge(
      weeks: ref.watch(goalWeeksDoneProvider).length,
    );

    if (!account.isSignedIn) {
      return Row(
        mainAxisAlignment: .spaceBetween,
        spacing: AppSpacing.gap12,
        children: [
          Semantics(
            header: true,
            child: Text(texts.navProfile, style: AppTypography.h1),
          ),
          Flexible(child: weeks),
        ],
      );
    }

    return Stack(
      children: [
        SizedBox(
          width: double.infinity,
          child: Column(
            spacing: AppSpacing.gap10,
            children: [
              UserHeader(
                account: account,
                onPhoto: account.profile == null
                    ? null
                    : () => changeAvatar(context, ref),
              ),
              weeks,
            ],
          ),
        ),
        Positioned(
          top: 0,
          right: 0,
          child: GlassIconButton(
            icon: Icons.settings_outlined,
            semanticLabel: texts.account,
            onTap: () => unawaited(context.pushNamed(AppRoute.account.name)),
          ),
        ),
      ],
    );
  }
}
