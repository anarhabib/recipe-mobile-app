import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/content_width.dart';
import 'package:mise/features/nutrition/presentation/widgets/diary_layout.dart';

/// Quiet shapes where the week and the ring card will be, while the meals
/// load.
class DiaryLoading extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final shape = AppPalette.of(context).track;

    return Semantics(
      label: AppLocalizations.of(context).diaryLoading,
      liveRegion: true,
      child: Padding(
        padding: const .symmetric(horizontal: DiaryLayout.cardSide),
        child: ContentWidth(
          child: Column(
            spacing: AppSpacing.gap14,
            children: [
              Container(
                height: DiaryLayout.loadingWeekHeight,
                decoration: BoxDecoration(
                  color: shape,
                  borderRadius: DiaryLayout.weekRadius,
                ),
              ),
              Container(
                height: DiaryLayout.loadingCardHeight,
                decoration: BoxDecoration(
                  color: shape,
                  borderRadius: AppRadii.card,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
