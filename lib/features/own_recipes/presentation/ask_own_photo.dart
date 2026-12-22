import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/features/own_recipes/data/own_photo_maker.dart';
import 'package:mise/features/own_recipes/presentation/widgets/photo_origin_sheet.dart';

/// Asks for a photo from the camera or the gallery. Gives null when the
/// user changed their mind, or when it couldn't be opened, which a toast
/// says.
Future<Uint8List?> askOwnPhoto(BuildContext context, WidgetRef ref) async {
  final origin = await showPhotoOriginSheet(context);
  if (origin == null || !context.mounted) return null;

  final result = await ref.read(ownPhotoPickerProvider)(origin);
  if (!context.mounted) return null;

  switch (result) {
    case Ok(:final value):
      return value;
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
