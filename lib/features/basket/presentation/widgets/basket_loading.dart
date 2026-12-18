import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';

/// A quiet shape where the first recipe will be, while the basket loads.
class BasketLoading extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: AppLocalizations.of(context).basketLoading,
      liveRegion: true,
      child: Align(
        alignment: .topCenter,
        child: Container(
          height: BasketLayout.loadingGroupHeight,
          margin: const .symmetric(horizontal: BasketLayout.listSide),
          decoration: BoxDecoration(
            color: AppPalette.of(context).track,
            borderRadius: BasketLayout.groupRadius,
          ),
        ),
      ),
    );
  }
}
