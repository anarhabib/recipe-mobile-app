import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/motion/app_durations.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/nush_loader.dart';
import 'package:nush/core/widgets/rise_in.dart';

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
