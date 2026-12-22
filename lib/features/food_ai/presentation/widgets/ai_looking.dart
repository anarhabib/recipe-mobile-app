import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/nush_loader.dart';

/// The logo's dots and one line while the AI thinks.
class AiLooking extends StatelessWidget {
  const new({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      liveRegion: true,
      child: Column(
        spacing: AppSpacing.gap8,
        children: [
          NushLoader(
            style: AppTypography.headlineBold,
            color: colors.onSurface,
            dotColor: colors.secondary,
          ),
          Text(text, textAlign: .center, style: AppTypography.body),
        ],
      ),
    );
  }
}
