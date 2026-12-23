import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/widgets/light_page.dart';
import 'package:nush/core/widgets/rise_in.dart';
import 'package:nush/core/widgets/wide_button.dart';
import 'package:nush/features/pantry/presentation/pantry_add_sheet.dart';
import 'package:nush/features/pantry/presentation/widgets/pantry_content.dart';
import 'package:nush/features/pantry/presentation/widgets/pantry_header.dart';

/// My pantry: what is at home, what runs low and what to use soon. Opened
/// from Profile; the Basket tab shows the same list.
class PantryScreen extends ConsumerWidget {
  const new({super.key});

  // Opened from a link there is nothing to go back to, so Profile opens.
  static void _goBack(BuildContext context) {
    if (context.canPop()) return context.pop();

    context.goNamed(AppRoute.profile.name);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return LightPage(
      onBack: () => _goBack(context),
      footer: WideButton(
        label: AppLocalizations.of(context).pantryAdd,
        onTap: () => unawaited(addToPantry(context, ref)),
      ),
      children: const [
        RiseIn(child: PantryHeader()),
        RiseIn(order: 1, child: PantryContent()),
      ],
    );
  }
}
