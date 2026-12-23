import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_glass.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/core/theme/app_radii.dart';
import 'package:nush/core/theme/app_shadows.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/glass_surface.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/features/cooking/domain/step_timer.dart';
import 'package:nush/features/cooking/presentation/widgets/cook_layout.dart';

/// The saffron button under the clock: start, pause, continue or restart.
class TimerButton extends StatelessWidget {
  const new({required this.status, required this.onTap, super.key});

  final StepTimerStatus status;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final ink = Theme.of(context).colorScheme.onSecondary;
    final (icon, label) = switch (status) {
      .ready => (Icons.play_arrow_rounded, texts.cookTimerStart),
      .running => (Icons.pause_rounded, texts.cookTimerPause),
      .paused => (Icons.play_arrow_rounded, texts.cookTimerResume),
      .done => (Icons.replay_rounded, texts.cookTimerRestart),
    };

    return Pressable(
      onTap: onTap,
      child: GlassSurface(
        borderRadius: AppRadii.pill,
        fill: AppPalette.of(context).saffron
            .withValues(alpha: AppGlass.tintedFill),
        tinted: true,
        shadows: AppShadows.glassTinted,
        child: Container(
          height: AppSpacing.tapTarget,
          padding: const .symmetric(horizontal: AppSpacing.gap18),
          child: Row(
            mainAxisSize: .min,
            spacing: AppSpacing.gap6,
            children: [
              Icon(icon, size: CookLayout.timerIcon, color: ink),
              Text(
                label,
                style: AppTypography.labelStrong.copyWith(color: ink),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
