import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/features/recipes/presentation/widgets/discover_layout.dart';

/// The round search field on Discover. Searching the recipes comes in
/// Phase 3; for now it only takes text.
class DiscoverSearchField extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final hintColor = colors.onSurfaceVariant;

    return SizedBox(
      height: DiscoverLayout.searchHeight,
      child: TextField(
        style: AppTypography.label.copyWith(color: colors.onSurface),
        textInputAction: .search,
        decoration: InputDecoration(
          hintText: AppLocalizations.of(context).discoverSearchHint,
          hintStyle: AppTypography.label.copyWith(color: hintColor),
          prefixIcon: Icon(
            Icons.search,
            size: DiscoverLayout.searchIcon,
            color: hintColor,
          ),
          filled: true,
          fillColor: colors.surface,
          contentPadding: const .symmetric(horizontal: AppSpacing.gap18),
          border: const OutlineInputBorder(
            borderRadius: AppRadii.pill,
            borderSide: .none,
          ),
        ),
      ),
    );
  }
}
