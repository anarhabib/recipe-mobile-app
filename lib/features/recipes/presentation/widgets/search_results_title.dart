import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/pressable.dart';
import 'package:nush/core/widgets/section_title.dart';

/// The number of recipes found, read out when it changes, and a button that
/// removes the filters.
class SearchResultsTitle extends StatelessWidget {
  const new({required this.count, required this.onClearFilters, super.key});

  final int count;

  /// Null when no filter is picked.
  final VoidCallback? onClearFilters;

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final onClearFilters = this.onClearFilters;

    // As tall with the button as without it, so the cards never jump.
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: AppSpacing.tapTarget),
      child: Row(
        spacing: AppSpacing.gap12,
        children: [
          Expanded(
            child: Semantics(
              liveRegion: true,
              child: SectionTitle(texts.searchResults(count)),
            ),
          ),
          if (onClearFilters != null)
            Pressable(
              onTap: onClearFilters,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  minHeight: AppSpacing.tapTarget,
                ),
                child: Center(
                  widthFactor: 1,
                  heightFactor: 1,
                  child: Text(
                    texts.searchClearFilters,
                    style: AppTypography.labelStrong,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
