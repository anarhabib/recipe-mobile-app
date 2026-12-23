import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_palette.dart';
import 'package:nush/features/profile/presentation/widgets/profile_layout.dart';

/// A quiet shape where the first card will be, while the credits load.
class CreditsLoading extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: AppLocalizations.of(context).creditsLoading,
      liveRegion: true,
      child: Container(
        height: ProfileLayout.loadingCardHeight,
        decoration: BoxDecoration(
          color: AppPalette.of(context).track,
          borderRadius: ProfileLayout.creditRadius,
        ),
      ),
    );
  }
}
