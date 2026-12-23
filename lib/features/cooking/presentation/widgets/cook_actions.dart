import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/features/cooking/presentation/widgets/cook_layout.dart';
import 'package:nush/features/cooking/presentation/widgets/cook_main_button.dart';
import 'package:nush/features/cooking/presentation/widgets/cook_round_button.dart';
import 'package:nush/features/cooking/presentation/widgets/done_morph.dart';

/// The buttons at the bottom: the previous step, and the next one. On the
/// last step Next becomes Done (animation 28).
class CookActions extends StatelessWidget {
  const new({
    required this.isFirst,
    required this.isLast,
    required this.onPrevious,
    required this.onNext,
    required this.onDone,
    super.key,
  });

  final bool isFirst;
  final bool isLast;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final bottom = math.max(
      CookLayout.bottomGap,
      MediaQuery.paddingOf(context).bottom + AppSpacing.gap12,
    );

    final next = CookMainButton(
      label: texts.cookNext,
      icon: Icons.arrow_forward_rounded,
      onTap: onNext,
    );
    final done = DoneMorph(
      child: CookMainButton(
        label: texts.cookDone,
        icon: Icons.check_rounded,
        iconFirst: true,
        onTap: onDone,
      ),
    );

    return Padding(
      padding: .fromLTRB(
        AppSpacing.screenSide,
        AppSpacing.gap12,
        AppSpacing.screenSide,
        bottom,
      ),
      child: Row(
        spacing: AppSpacing.gap10,
        children: [
          CookRoundButton(
            icon: Icons.chevron_left_rounded,
            iconSize: CookLayout.backIcon,
            size: AppSpacing.ctaHeight,
            label: texts.cookPrevious,
            onTap: isFirst ? null : onPrevious,
          ),
          Expanded(child: isLast ? done : next),
        ],
      ),
    );
  }
}
