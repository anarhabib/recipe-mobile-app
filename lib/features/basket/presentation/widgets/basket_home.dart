import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/core/widgets/wide_button.dart';
import 'package:nush/features/basket/presentation/widgets/basket_body.dart';
import 'package:nush/features/pantry/presentation/pantry_add_sheet.dart';
import 'package:nush/features/pantry/presentation/widgets/pantry_content.dart';

/// The "At home" side of the Basket tab, with Add above the tab bar.
class BasketHome extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return BasketBody(
      list: const Padding(
        padding: .symmetric(horizontal: AppSpacing.screenSide),
        child: RiseIn(order: 1, child: PantryContent()),
      ),
      shareBar: RiseIn(
        order: 2,
        child: WideButton(
          label: AppLocalizations.of(context).pantryAdd,
          onTap: () => unawaited(addToPantry(context, ref)),
        ),
      ),
    );
  }
}
