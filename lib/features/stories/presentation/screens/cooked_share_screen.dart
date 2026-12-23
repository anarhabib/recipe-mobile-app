import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/features/cooked/data/recipe_cooks_source.dart';
import 'package:mise/features/cooked/presentation/widgets/share_cooked_button.dart';
import 'package:mise/features/stories/data/own_photo.dart';
import 'package:mise/features/stories/domain/entities/cooked_story.dart';
import 'package:mise/features/stories/presentation/providers/cooked_story_provider.dart';
import 'package:mise/features/stories/presentation/providers/recipe_link.dart';
import 'package:mise/features/stories/presentation/widgets/cooked_story_card.dart';
import 'package:mise/features/stories/presentation/widgets/own_photo_story_card.dart';
import 'package:mise/features/stories/presentation/widgets/share_done_header.dart';
import 'package:mise/features/stories/presentation/widgets/share_photo_row.dart';
import 'package:mise/features/stories/presentation/widgets/story_share_page.dart';

/// After the last step of How to make: "Enjoy your meal!" over the dish,
/// and the "Bişirdim" card to share (roadmap 3.9, `docs/DESIGN.md` §7).
///
/// The meal is already in the diary, so closing goes to the Diary.
class CookedShareScreen extends ConsumerStatefulWidget {
  const new({required this.recipeId, super.key});

  final String recipeId;

  @override
  ConsumerState<CookedShareScreen> createState() => _CookedShareScreenState();
}

class _CookedShareScreenState extends ConsumerState<CookedShareScreen> {
  /// The two parts of a card with the user's own photo.
  final GlobalKey _photoKey = GlobalKey();
  final GlobalKey _stickerKey = GlobalKey();

  /// Null shows the recipe's photo.
  Uint8List? _ownPhoto;

  /// True while the camera is open, so a second tap waits.
  bool _isBusy = false;

  /// Takes the user's photo with the camera, or drops the one they took.
  Future<void> _switchPhoto() async {
    if (_isBusy) return;
    if (_ownPhoto != null) return setState(() => _ownPhoto = null);

    _isBusy = true;
    final result = await ref.read(ownPhotoTakerProvider)();
    _isBusy = false;
    if (!mounted) return;

    switch (result) {
      case Ok(:final value?):
        setState(() => _ownPhoto = value);
      case Ok():
        break; // The camera was closed without a photo.
      case Err():
        final texts = AppLocalizations.of(context);
        AppToast.show(
          context,
          title: texts.shareCameraTitle,
          message: texts.shareCameraText,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final story = ref.watch(cookedStoryProvider(widget.recipeId)).value;
    final languageCode = ref.watch(appLocaleProvider).languageCode;
    final hasOwnPhoto = _ownPhoto != null;

    return StorySharePage(
      photo: story?.photo,
      header: story == null
          ? null
          : ShareDoneHeader(stepCount: story.stepCount),
      card: story == null ? null : _card(story, languageCode),
      cardName: story?.dish.resolve(languageCode) ?? '',
      link: recipeLinkOf(ref, widget.recipeId),
      option: SharePhotoRow(
        hasOwnPhoto: hasOwnPhoto,
        onTap: () => unawaited(_switchPhoto()),
      ),
      extraButton: ref.watch(canShareCookedProvider(widget.recipeId))
          ? ShareCookedButton(recipeId: widget.recipeId, photo: _ownPhoto)
          : null,
      stickerParts: hasOwnPhoto
          ? (background: _photoKey, sticker: _stickerKey)
          : null,
      onClose: () => context.goNamed(AppRoute.diary.name),
    );
  }

  Widget _card(CookedStory story, String languageCode) {
    final photo = _ownPhoto;
    if (photo == null) {
      return CookedStoryCard(story: story, languageCode: languageCode);
    }

    return OwnPhotoStoryCard(
      story: story,
      languageCode: languageCode,
      photo: photo,
      photoKey: _photoKey,
      stickerKey: _stickerKey,
    );
  }
}
