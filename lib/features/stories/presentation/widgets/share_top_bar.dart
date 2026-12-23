import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/glass_icon_button.dart';
import 'package:nush/core/widgets/rise_in.dart';

/// The close button and, under it, a [header] such as "Enjoy your meal!".
class ShareTopBar extends StatelessWidget {
  const new({required this.onClose, this.header, super.key});

  final VoidCallback onClose;
  final Widget? header;

  @override
  Widget build(BuildContext context) {
    final header = this.header;

    return Padding(
      padding: const .fromLTRB(
        AppSpacing.screenSideWide,
        AppSpacing.screenTop,
        AppSpacing.screenSideWide,
        0,
      ),
      child: Column(
        crossAxisAlignment: .start,
        spacing: AppSpacing.gap18,
        children: [
          RiseIn(
            child: GlassIconButton(
              icon: Icons.close_rounded,
              semanticLabel: AppLocalizations.of(context).shareClose,
              onTap: onClose,
            ),
          ),
          if (header != null) RiseIn(order: 1, child: header),
        ],
      ),
    );
  }
}
