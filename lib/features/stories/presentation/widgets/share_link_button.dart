import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/utils/text_sharer.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/features/stories/presentation/widgets/share_glass_button.dart';

/// Sends the link to the dish's web page with the phone's share sheet.
class ShareLinkButton extends ConsumerWidget {
  const new({required this.dish, required this.link, super.key});

  final String dish;
  final Uri link;

  Future<void> _send(BuildContext context, WidgetRef ref) async {
    final texts = AppLocalizations.of(context);
    final box = context.findRenderObject();
    final isOpen = await ref.read(textSharerProvider)(
      texts.linkShareText(dish, link.toString()),
      // An iPad points the share sheet at the button.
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
    return ShareGlassButton(
      label: AppLocalizations.of(context).linkShare,
      onTap: () => unawaited(_send(context, ref)),
    );
  }
}
