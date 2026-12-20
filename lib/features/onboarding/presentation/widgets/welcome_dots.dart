import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/motion/app_curves.dart';
import 'package:mise/core/motion/app_durations.dart';
import 'package:mise/core/motion/reduced_motion.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/features/onboarding/presentation/widgets/welcome_layout.dart';

/// One dot per page. The open page's dot is longer (animation 4).
class WelcomeDots extends StatelessWidget {
  const new({required this.count, required this.openPage, super.key});

  final int count;
  final int openPage;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: AppLocalizations.of(context).welcomePage(openPage + 1, count),
      child: Row(
        mainAxisAlignment: .center,
        spacing: AppSpacing.gap6,
        children: [
          for (var page = 0; page < count; page++)
            _Dot(isOpen: page == openPage),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const new({required this.isOpen});

  final bool isOpen;

  @override
  Widget build(BuildContext context) {
    final white = Theme.of(context).colorScheme.surface;

    return AnimatedContainer(
      duration: ReducedMotion.duration(context, AppDurations.pageDot),
      curve: AppCurves.smoothOut,
      width: isOpen ? WelcomeLayout.dotOpen : WelcomeLayout.dot,
      height: WelcomeLayout.dot,
      decoration: BoxDecoration(
        color: white.withValues(alpha: isOpen ? 1 : WelcomeLayout.dotOpacity),
        borderRadius: AppRadii.pill,
      ),
    );
  }
}
