import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/switch_row.dart';
import 'package:mise/features/pantry/data/pantry_store.dart';
import 'package:mise/features/planner/data/menu_choices_store.dart';

/// "Use what's at home" with its switch, on the week menu's sheet. While
/// nothing is marked as being at home, a tap opens that list first.
class WeekMenuPantryRow extends ConsumerWidget {
  const new({super.key});

  static Future<void> _pickFirst(BuildContext context, WidgetRef ref) async {
    await context.pushNamed(AppRoute.pantry.name);
    if (!context.mounted || ref.read(pantryStoreProvider).isEmpty) return;

    ref.read(menuChoicesStoreProvider.notifier).setUsesPantry(isOn: true);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);
    final count = ref.watch(pantryStoreProvider).length;
    final isOn = count > 0 && ref.watch(menuChoicesStoreProvider).usesPantry;

    return SwitchRow(
      icon: Icons.kitchen_outlined,
      title: texts.weekMenuPantry,
      detail: count == 0
          ? texts.weekMenuPantryEmpty
          : texts.weekMenuPantryMore(count),
      isOn: isOn,
      onTap: count == 0
          ? () => unawaited(_pickFirst(context, ref))
          : () => ref
                .read(menuChoicesStoreProvider.notifier)
                .setUsesPantry(isOn: !isOn),
    );
  }
}
