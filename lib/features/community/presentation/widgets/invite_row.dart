import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/flags/feature.dart';
import 'package:mise/core/flags/feature_flags.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/links/nush_site.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/utils/text_sharer.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/features/profile/presentation/widgets/profile_link_row.dart';

/// Sends the user's own invitation link. There only while our website is
/// online.
class InviteRow extends ConsumerWidget {
  const new({required this.handle, super.key});

  final String handle;

  Future<void> _send(BuildContext context, WidgetRef ref) async {
    final texts = AppLocalizations.of(context);
    final box = context.findRenderObject();
    final isOpen = await ref.read(textSharerProvider)(
      texts.inviteText(NushSite.invite(handle).toString()),
      origin: box is RenderBox
          ? box.localToGlobal(Offset.zero) & box.size
          : null,
    );
    if (isOpen || !context.mounted) return;

    AppToast.show(
      context,
      title: texts.linkFailedTitle,
      message: texts.shareFailedText,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(featureFlagsProvider).isOn(Feature.webLinks)) {
      return const SizedBox.shrink();
    }

    final texts = AppLocalizations.of(context);

    return Padding(
      padding: const .only(bottom: AppSpacing.gap14),
      child: ProfileLinkRow(
        icon: Icons.person_add_alt_rounded,
        iconColor: Theme.of(context).colorScheme.primary,
        title: texts.inviteFriend,
        detail: texts.inviteFriendDetail,
        onTap: () => unawaited(_send(context, ref)),
      ),
    );
  }
}
