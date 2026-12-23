import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/widgets/glass_icon_button.dart';

/// The round Back button on light pages. The page scrolls below it, so its
/// glass is blurred.
class GlassBackButton extends StatelessWidget {
  const new({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GlassIconButton(
      icon: Icons.chevron_left_rounded,
      semanticLabel: AppLocalizations.of(context).back,
      onTap: onTap,
      blurred: true,
    );
  }
}
