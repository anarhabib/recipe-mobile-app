import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/core/widgets/ask_sheet.dart';
import 'package:mise/core/widgets/light_sheet.dart';
import 'package:mise/features/cooked/data/cooked_actions.dart';
import 'package:mise/features/cooked/presentation/widgets/share_cooked_sheet.dart';
import 'package:mise/features/own_recipes/data/own_photo_maker.dart';
import 'package:mise/features/own_recipes/presentation/ask_own_photo.dart';
import 'package:mise/features/profile/data/account_store.dart';

/// Shows the user's photo of the dish under the recipe. [taken] is one they
/// have just taken; without it they are asked for one. Gives true once it is
/// shared, which a toast says too.
Future<bool> shareCooked(
  BuildContext context,
  WidgetRef ref,
  String recipeId, {
  Uint8List? taken,
}) async {
  if (ref.read(accountStoreProvider).handle == null) {
    await _askForAccount(context, ref);

    return false;
  }

  final photo = taken == null
      ? await askOwnPhoto(context, ref)
      : await _smaller(context, ref, taken);
  if (photo == null || !context.mounted) return false;

  final actions = ref.read(cookedActionsProvider);
  final isShared = await showLightSheet<bool>(
    context,
    ShareCookedSheet(
      photo: photo,
      onChangePhoto: () => askOwnPhoto(context, ref),
      onShare: (photo) => actions.share(recipeId, photo),
    ),
  );
  if (isShared != true || !context.mounted) return false;

  final texts = AppLocalizations.of(context);
  AppToast.show(
    context,
    title: texts.cookedShared,
    message: texts.cookedSharedMore,
  );

  return true;
}

/// The camera's photo without the place and time it was taken. Null, with a
/// toast, when it can't be read.
Future<Uint8List?> _smaller(
  BuildContext context,
  WidgetRef ref,
  Uint8List photo,
) async {
  try {
    return await ref.read(ownPhotoShrinkerProvider)(photo);
  } on Exception {
    if (!context.mounted) return null;

    final texts = AppLocalizations.of(context);
    AppToast.show(
      context,
      title: texts.ownRecipePhotoFailed,
      message: texts.ownRecipePhotoFailedMore,
    );

    return null;
  }
}

Future<void> _askForAccount(BuildContext context, WidgetRef ref) async {
  final texts = AppLocalizations.of(context);
  final isSignedIn = ref.read(accountStoreProvider).isSignedIn;

  final isYes = await showAskSheet(
    context,
    title: texts.cookedNeedAccountTitle,
    text: texts.cookedNeedAccount,
    mainLabel: isSignedIn ? texts.accountPickName : texts.accountLogIn,
    quietLabel: texts.cookedNotNow,
  );
  if (isYes != true || !context.mounted) return;

  final page = isSignedIn ? AppRoute.pickHandle : AppRoute.signIn;
  unawaited(context.pushNamed(page.name));
}
