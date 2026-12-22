import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/features/food_ai/data/repositories/food_ai_repository_provider.dart';
import 'package:mise/features/food_ai/presentation/widgets/ai_photo_page.dart';
import 'package:mise/features/food_ai/presentation/widgets/fridge_found.dart';
import 'package:mise/features/food_ai/presentation/widgets/two_line_title.dart';
import 'package:mise/features/pantry/data/pantry_store.dart';

/// Fills My pantry from a photo of the fridge.
/// Design: `design/screens/AiPhoto.dc.html`, screen 6.
class FridgePhotoScreen extends ConsumerWidget {
  const new({super.key});

  static void _close(BuildContext context) {
    if (context.canPop()) return context.pop();

    context.goNamed(AppRoute.profile.name);
  }

  static void _add(BuildContext context, WidgetRef ref, Set<String> ids) {
    final texts = AppLocalizations.of(context);
    ref.read(pantryStoreProvider.notifier).addAll(ids);
    AppToast.show(
      context,
      title: texts.fridgeAddedTitle,
      message: texts.fridgeAddedText(ids.length),
    );
    _close(context);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final texts = AppLocalizations.of(context);

    return AiPhotoPage<Set<String>>(
      title: TwoLineTitle(
        light: texts.fridgePhotoLight,
        bold: texts.fridgePhotoBold,
      ),
      hints: [texts.fridgePhotoHintNear, texts.fridgePhotoHintGuess],
      lookingText: texts.fridgePhotoLooking,
      ask: ref.watch(foodAiRepositoryProvider).fridge,
      onBack: () => _close(context),
      answerBuilder: (ids, _) => FridgeFound(
        ingredientIds: ids,
        languageCode: ref.watch(appLocaleProvider).languageCode,
        onAdd: (picked) => _add(context, ref, picked),
      ),
    );
  }
}
