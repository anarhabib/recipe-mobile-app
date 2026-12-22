import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_glass.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/glass_surface.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/core/widgets/wide_button.dart';
import 'package:mise/features/food_ai/presentation/widgets/quiet_note.dart';

/// Before the camera: how to take the photo and where it goes.
class AiPhotoStart extends StatelessWidget {
  const new({
    required this.title,
    required this.hints,
    required this.onTake,
    super.key,
  });

  final Widget title;
  final List<String> hints;
  final VoidCallback onTake;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final surface = Theme.of(context).colorScheme.surface;

    return Column(
      crossAxisAlignment: .stretch,
      spacing: AppSpacing.gap18,
      children: [
        RiseIn(child: title),
        RiseIn(
          order: 1,
          child: GlassSurface(
            borderRadius: AppRadii.listCard,
            fill: surface.withValues(alpha: AppGlass.meshCardFill),
            blurred: false,
            child: Padding(
              padding: const .all(AppSpacing.gap18),
              child: Column(
                crossAxisAlignment: .stretch,
                spacing: AppSpacing.gap14,
                children: [
                  for (final hint in hints)
                    Text(hint, style: AppTypography.body),
                ],
              ),
            ),
          ),
        ),
        RiseIn(order: 2, child: QuietNote(texts.aiPhotoPrivacy)),
        RiseIn(
          order: 3,
          child: WideButton(label: texts.aiPhotoTake, onTap: onTake),
        ),
      ],
    );
  }
}
