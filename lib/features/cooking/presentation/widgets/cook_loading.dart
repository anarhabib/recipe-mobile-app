import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/nush_loader.dart';
import 'package:mise/core/widgets/rise_in.dart';

/// While the steps load. The logo comes only after a moment, because the
/// steps are usually on the phone already.
class CookLoading extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      label: AppLocalizations.of(context).recipeLoading,
      excludeSemantics: true,
      child: Center(
        child: RiseIn(
          delay: AppDurations.spinnerDelay,
          child: NushLoader(
            style: AppTypography.logoOpening,
            color: colors.onInverseSurface,
            dotColor: colors.secondary,
          ),
        ),
      ),
    );
  }
}
