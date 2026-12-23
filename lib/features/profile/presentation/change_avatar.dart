import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/features/own_recipes/data/own_photo_maker.dart';
import 'package:mise/features/profile/data/account_store.dart';
import 'package:mise/features/profile/data/avatar_maker.dart';
import 'package:mise/features/profile/presentation/widgets/avatar_sheet.dart';

/// Lets the user pick, change or remove their profile photo. A toast says
/// when it couldn't be opened or saved.
Future<void> changeAvatar(BuildContext context, WidgetRef ref) async {
  final hasOwn = ref.read(accountStoreProvider).profile?.photo != null;
  final choice = await showAvatarSheet(context, canRemove: hasOwn);
  if (choice == null || !context.mounted) return;

  final Uint8List? photo;
  switch (choice) {
    case .remove:
      photo = null;
    case .camera || .gallery:
      photo = await _pick(context, ref, choice);
      if (photo == null) return;
  }
  if (!context.mounted) return;

  final result = await ref
      .read(accountStoreProvider.notifier)
      .changePhoto(photo);
  if (result is Err && context.mounted) {
    final texts = AppLocalizations.of(context);
    AppToast.show(
      context,
      title: texts.avatarFailed,
      message: texts.communityFailedMore,
    );
  }
}

/// The picked photo as a small square, or null when there is none.
Future<Uint8List?> _pick(
  BuildContext context,
  WidgetRef ref,
  AvatarChoice choice,
) async {
  final origin = choice == .camera
      ? OwnPhotoOrigin.camera
      : OwnPhotoOrigin.gallery;
  final result = await ref.read(ownPhotoPickerProvider)(origin);
  if (!context.mounted) return null;

  switch (result) {
    case Ok(:final value):
      if (value == null) return null;

      return await ref.read(avatarMakerProvider)(value);
    case Err():
      final texts = AppLocalizations.of(context);
      AppToast.show(
        context,
        title: texts.ownRecipePhotoFailed,
        message: texts.ownRecipePhotoFailedMore,
      );

      return null;
  }
}
