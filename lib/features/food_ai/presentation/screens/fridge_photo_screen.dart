import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nush/app/router/routes.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/core/l10n/app_locale.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/widgets/app_toast.dart';
import 'package:nush/features/food_ai/data/repositories/food_ai_repository_provider.dart';
import 'package:nush/features/food_ai/domain/entities/fridge_scan.dart';
import 'package:nush/features/food_ai/presentation/widgets/ai_photo_page.dart';
import 'package:nush/features/food_ai/presentation/widgets/fridge_found.dart';
import 'package:nush/features/food_ai/presentation/widgets/two_line_title.dart';
import 'package:nush/features/pantry/data/pantry_store.dart';
import 'package:nush/features/pantry/presentation/pantry_add_sheet.dart';

/// Fills My pantry from photos of the fridge. Every photo adds to the same
/// list, and nothing is taken out of the pantry.
/// Design: `design/screens/AiPhoto.dc.html`, screen 6.
class FridgePhotoScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<FridgePhotoScreen> createState() => _FridgePhotoScreenState();
}

class _FridgePhotoScreenState extends ConsumerState<FridgePhotoScreen> {
  var _scan = const FridgeScan();

  /// What the user ticked or unticked by hand.
  final _choices = <String, bool>{};

  void _close() {
    if (context.canPop()) return context.pop();

    context.goNamed(AppRoute.profile.name);
  }

  /// A later photo that fails keeps what the earlier ones found.
  Future<Result<FridgeScan>> _ask(Uint8List photo) async {
    final result = await ref.read(foodAiRepositoryProvider).fridge(photo);
    if (result case Ok(:final value)) return Ok(_scan = _scan.plus(value));

    final isFirst = _scan.seenIds.isEmpty && _scan.unsureIds.isEmpty;
    if (isFirst || !mounted) return result;

    final texts = AppLocalizations.of(context);
    AppToast.show(
      context,
      title: texts.fridgeNothingMoreTitle,
      message: texts.fridgeNothingMoreText,
    );

    return Ok(_scan);
  }

  Set<String> get _picked {
    return {
      for (final id in _scan.seenIds)
        if (_choices[id] ?? true) id,
      for (final MapEntry(:key, :value) in _choices.entries)
        if (value) key,
    };
  }

  Future<void> _addByHand() async {
    final ids = await showPantryAddSheet(context, offersPhoto: false);
    if (ids == null || !mounted) return;

    setState(() {
      for (final id in ids) {
        _choices[id] = true;
      }
    });
  }

  void _add() {
    final texts = AppLocalizations.of(context);
    final ids = _picked;
    ref.read(pantryStoreProvider.notifier).addAll(ids);
    AppToast.show(
      context,
      title: texts.fridgeAddedTitle,
      message: texts.fridgeAddedText(ids.length),
    );
    _close();
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return AiPhotoPage<FridgeScan>(
      title: TwoLineTitle(
        light: texts.fridgePhotoLight,
        bold: texts.fridgePhotoBold,
      ),
      hints: [texts.fridgePhotoHintNear, texts.fridgePhotoHintGuess],
      lookingText: texts.fridgePhotoLooking,
      ask: _ask,
      onBack: _close,
      answerBuilder: (scan, _, takeAnother) => FridgeFound(
        scan: scan,
        picked: _picked,
        languageCode: ref.watch(appLocaleProvider).languageCode,
        onToggle: (id) => setState(() => _choices[id] = !_picked.contains(id)),
        onAnotherPhoto: takeAnother,
        onAddByHand: () => unawaited(_addByHand()),
        onAdd: _add,
      ),
    );
  }
}
