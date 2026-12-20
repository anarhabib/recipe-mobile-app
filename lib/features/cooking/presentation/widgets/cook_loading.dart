import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/widgets/rise_in.dart';

/// While the steps load. The spinner comes only after a moment, because the
/// steps are usually on the phone already.
class CookLoading extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: AppLocalizations.of(context).recipeLoading,
      child: Center(
        child: RiseIn(
          delay: AppDurations.spinnerDelay,
          child: CircularProgressIndicator(
            color: Theme.of(context).colorScheme.onInverseSurface,
            strokeCap: .round,
          ),
        ),
      ),
    );
  }
}
