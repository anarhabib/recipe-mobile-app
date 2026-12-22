import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/glass_icon_button.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/stories/domain/entities/cooked_story.dart';
import 'package:mise/features/stories/presentation/widgets/share_done_header.dart';

/// The close button and, once the recipe is read, "Enjoy your meal!".
class ShareTopBar extends StatelessWidget {
  const new({required this.story, required this.onClose, super.key});

  final CookedStory? story;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final story = this.story;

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
          if (story != null)
            RiseIn(
              order: 1,
              child: ShareDoneHeader(stepCount: story.stepCount),
            ),
        ],
      ),
    );
  }
}
