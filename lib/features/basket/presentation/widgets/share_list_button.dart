import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/glass_icon_button.dart';

/// Opens the phone's share sheet with the list. [onShare] gets the button's
/// place on the screen, because an iPad points the sheet at it.
class ShareListButton extends StatelessWidget {
  const new({required this.onShare, super.key});

  static const _iconSize = 21.0;

  final ValueChanged<Rect?> onShare;

  void _share(BuildContext context) {
    final box = context.findRenderObject();
    final place = box is RenderBox
        ? box.localToGlobal(Offset.zero) & box.size
        : null;

    onShare(place);
  }

  @override
  Widget build(BuildContext context) {
    return GlassIconButton(
      icon: Icons.share_outlined,
      iconSize: _iconSize,
      semanticLabel: AppLocalizations.of(context).shareList,
      onTap: () => _share(context),
    );
  }
}
