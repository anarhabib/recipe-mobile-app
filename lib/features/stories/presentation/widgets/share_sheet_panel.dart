import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/mesh_background.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/core/widgets/sheet_grab.dart';
import 'package:mise/features/stories/presentation/widgets/share_glass_button.dart';
import 'package:mise/features/stories/presentation/widgets/share_main_button.dart';

/// The light sheet at the bottom of the share page
/// (`design/screens/ShareSheet.dc.html`): the title, the card [preview] and
/// the three ways to share it.
class ShareSheetPanel extends StatelessWidget {
  const new({
    required this.preview,
    required this.onInstagram,
    required this.onOtherApp,
    required this.onSave,
    this.option,
    this.extraButton,
    super.key,
  });

  final Widget preview;

  /// What can be changed on the card, such as the photo on it.
  final Widget? option;

  /// Another way to share, under the main button.
  final Widget? extraButton;
  final VoidCallback onInstagram;
  final VoidCallback onOtherApp;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final option = this.option;
    final extraButton = this.extraButton;
    final bottom = MediaQuery.paddingOf(context).bottom + AppSpacing.gap16;

    return ClipRRect(
      borderRadius: AppRadii.sheet,
      child: MeshBackground(
        child: Padding(
          padding: .fromLTRB(
            AppSpacing.gap22,
            AppSpacing.gap10,
            AppSpacing.gap22,
            bottom,
          ),
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .stretch,
            spacing: AppSpacing.gap14,
            children: [
              const SheetGrab(),
              RiseIn(child: _Title(texts: texts)),
              RiseIn(order: 1, child: preview),
              if (option != null) RiseIn(order: 2, child: option),
              RiseIn(
                order: 3,
                child: ShareMainButton(
                  label: texts.shareInstagram,
                  onTap: onInstagram,
                ),
              ),
              if (extraButton != null) RiseIn(order: 4, child: extraButton),
              RiseIn(
                order: 5,
                child: Row(
                  spacing: AppSpacing.gap10,
                  children: [
                    Expanded(
                      child: ShareGlassButton(
                        label: texts.shareOtherApp,
                        onTap: onOtherApp,
                      ),
                    ),
                    Expanded(
                      child: ShareGlassButton(
                        label: texts.shareSave,
                        onTap: onSave,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Title extends StatelessWidget {
  const new({required this.texts});

  final AppLocalizations texts;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: texts.shareTitleStart,
            style: AppTypography.greetingLight,
          ),
          TextSpan(
            text: texts.shareTitleEnd,
            style: AppTypography.greetingBold,
          ),
        ],
      ),
    );
  }
}
