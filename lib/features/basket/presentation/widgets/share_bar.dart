import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/l10n/shopping_list_text.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/utils/link_opener.dart';
import 'package:nush/core/utils/text_sharer.dart';
import 'package:nush/core/utils/whatsapp_link.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/features/basket/presentation/providers/basket_state.dart';
import 'package:nush/features/basket/presentation/widgets/share_list_button.dart';
import 'package:nush/features/basket/presentation/widgets/whatsapp_button.dart';

/// Sends what is still to buy: to WhatsApp with the wide button, and to any
/// other app with the round one.
class ShareBar extends ConsumerWidget {
  const new({required this.state, super.key});

  final BasketState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      spacing: AppSpacing.gap8,
      children: [
        Expanded(
          child: WhatsAppButton(onTap: () => _sendToWhatsApp(context, ref)),
        ),
        ShareListButton(onTap: () => _share(context, ref)),
      ],
    );
  }

  String _text(BuildContext context, WidgetRef ref) {
    return ShoppingListText.write(
      AppLocalizations.of(context),
      languageCode: ref.read(appLocaleProvider).languageCode,
      items: state.items,
      ownItems: state.ownItems,
    );
  }

  /// Without WhatsApp on the phone, the share sheet opens instead.
  Future<void> _sendToWhatsApp(BuildContext context, WidgetRef ref) async {
    final link = whatsAppLink(_text(context, ref));

    final isOpen = await ref.read(linkOpenerProvider)(link);
    if (isOpen || !context.mounted) return;

    await _share(context, ref);
  }

  Future<void> _share(BuildContext context, WidgetRef ref) async {
    final texts = AppLocalizations.of(context);
    final share = ref.read(textSharerProvider);

    final isOpen = await share(_text(context, ref), origin: _place(context));
    if (isOpen || !context.mounted) return;

    AppToast.show(
      context,
      title: texts.shareListError,
      message: texts.shareListErrorMore,
    );
  }

  /// Where the bar is on the screen. An iPad points the share sheet at it.
  Rect? _place(BuildContext context) {
    final box = context.findRenderObject();
    if (box is! RenderBox) return null;

    return box.localToGlobal(Offset.zero) & box.size;
  }
}
