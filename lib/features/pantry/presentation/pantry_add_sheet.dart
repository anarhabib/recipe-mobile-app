import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/flags/feature.dart';
import 'package:nush/core/flags/feature_flags.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/add_choice_row.dart';
import 'package:nush/core/widgets/glass_search_field.dart';
import 'package:nush/core/widgets/light_sheet.dart';
import 'package:nush/core/widgets/wide_button.dart';
import 'package:nush/features/pantry/data/pantry_store.dart';
import 'package:nush/features/pantry/presentation/widgets/pantry_add_chips.dart';

/// Picks ingredients to add. Gives the picked ids, or null when closed.
/// With [offersPhoto] the fridge photo is offered too.
Future<Set<String>?> showPantryAddSheet(
  BuildContext context, {
  bool offersPhoto = true,
}) {
  return showLightSheet<Set<String>>(
    context,
    _AddSheet(offersPhoto: offersPhoto),
    isOverTabs: true,
  );
}

/// The sheet, and the picked ingredients into the pantry.
Future<void> addToPantry(BuildContext context, WidgetRef ref) async {
  final store = ref.read(pantryStoreProvider.notifier);
  final ids = await showPantryAddSheet(context);
  if (ids != null && ids.isNotEmpty) store.addAll(ids);
}

class _AddSheet extends ConsumerStatefulWidget {
  const new({required this.offersPhoto});

  final bool offersPhoto;

  @override
  ConsumerState<_AddSheet> createState() => _AddSheetState();
}

class _AddSheetState extends ConsumerState<_AddSheet> {
  static const _height = 0.86;

  final _search = TextEditingController();
  final _picked = <String>{};

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _toggle(String id) {
    setState(() {
      if (!_picked.remove(id)) _picked.add(id);
    });
  }

  void _openPhoto() {
    final router = GoRouter.of(context);
    Navigator.of(context).pop();
    unawaited(router.pushNamed(AppRoute.fridgePhoto.name));
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final canPhoto =
        widget.offersPhoto &&
        ref.watch(
          featureFlagsProvider.select(
            (flags) => flags.isOn(Feature.fridgePhoto),
          ),
        );
    final media = MediaQuery.of(context);

    return SizedBox(
      height: media.size.height * _height,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.screenSide).copyWith(
          bottom:
              AppSpacing.screenSide +
              media.viewInsets.bottom +
              media.padding.bottom,
        ),
        child: Column(
          crossAxisAlignment: .stretch,
          spacing: AppSpacing.gap12,
          children: [
            Text(texts.pantryAddTitle, style: AppTypography.h2),
            GlassSearchField(controller: _search, hint: texts.pantrySearch),
            if (canPhoto)
              AddChoiceRow(
                icon: Icons.photo_camera_outlined,
                title: texts.fridgePhoto,
                text: texts.fridgePhotoText,
                isPlus: true,
                onTap: _openPhoto,
              ),
            Expanded(
              child: PantryAddChips(
                search: _search,
                picked: _picked,
                onToggle: _toggle,
              ),
            ),
            if (_picked.isNotEmpty)
              WideButton(
                label: texts.pantryAddCount(_picked.length),
                onTap: () => Navigator.of(context).pop(_picked),
              ),
          ],
        ),
      ),
    );
  }
}
