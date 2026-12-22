import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/utils/widget_picture.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/features/stories/data/own_photo.dart';
import 'package:mise/features/stories/data/story_sharer_provider.dart';
import 'package:mise/features/stories/domain/entities/cooked_story.dart';
import 'package:mise/features/stories/presentation/providers/cooked_story_provider.dart';
import 'package:mise/features/stories/presentation/widgets/cooked_story_card.dart';
import 'package:mise/features/stories/presentation/widgets/own_photo_story_card.dart';
import 'package:mise/features/stories/presentation/widgets/share_backdrop.dart';
import 'package:mise/features/stories/presentation/widgets/share_photo_row.dart';
import 'package:mise/features/stories/presentation/widgets/share_sheet_panel.dart';
import 'package:mise/features/stories/presentation/widgets/share_top_bar.dart';
import 'package:mise/features/stories/presentation/widgets/story_layout.dart';
import 'package:mise/features/stories/presentation/widgets/story_preview.dart';

/// After the last step of How to make: "Enjoy your meal!" over the dish,
/// and a sheet to share the "Bişirdim" card to Instagram Stories, another
/// app or the phone's photos (roadmap 3.9, `docs/DESIGN.md` §7).
///
/// The meal is already in the diary, so closing goes to the Diary.
class CookedShareScreen extends ConsumerStatefulWidget {
  const new({required this.recipeId, super.key});

  final String recipeId;

  @override
  ConsumerState<CookedShareScreen> createState() => _CookedShareScreenState();
}

class _CookedShareScreenState extends ConsumerState<CookedShareScreen> {
  /// The whole card, and the two parts of one with the user's own photo.
  final GlobalKey _pictureKey = GlobalKey();
  final GlobalKey _photoKey = GlobalKey();
  final GlobalKey _stickerKey = GlobalKey();

  /// Null shows the recipe's photo.
  Uint8List? _ownPhoto;

  /// True while a picture is made and sent, so a second tap waits.
  bool _isBusy = false;

  void _close() => context.goNamed(AppRoute.diary.name);

  Future<Uint8List?> _pictureOf(GlobalKey key) {
    return widgetPicture(key, pixelRatio: StoryLayout.pixelRatio);
  }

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
        _tell(_texts.shareCameraTitle, _texts.shareCameraText);
    }
  }

  /// Makes the 1080 × 1920 picture and hands it to [send].
  Future<void> _share(
    Future<bool> Function(Uint8List picture) send, {
    bool isSave = false,
  }) async {
    if (_isBusy) return;

    _isBusy = true;
    final picture = await _pictureOf(_pictureKey);
    final isDone = picture != null && await send(picture);
    _isBusy = false;
    if (!mounted) return;

    if (!isDone) {
      _tell(_texts.shareFailedTitle, _texts.shareFailedText);
    } else if (isSave) {
      _tell(_texts.shareSavedTitle, _texts.shareSavedText);
    }
  }

  AppLocalizations get _texts => AppLocalizations.of(context);

  void _tell(String title, String message) {
    AppToast.show(context, title: title, message: message);
  }

  /// Without Instagram, or before the app has its Facebook App ID, the
  /// phone's share sheet opens instead, which offers Instagram too.
  Future<bool> _toInstagram(Uint8List picture) async {
    final sharer = ref.read(storySharerProvider);
    final hasOwnPhoto = _ownPhoto != null;
    final background = hasOwnPhoto ? await _pictureOf(_photoKey) : picture;
    final sticker = hasOwnPhoto ? await _pictureOf(_stickerKey) : null;
    if (background != null &&
        await sharer.toInstagram(background, sticker: sticker)) {
      return true;
    }

    return await sharer.toOtherApp(picture);
  }

  @override
  Widget build(BuildContext context) {
    final story = ref.watch(cookedStoryProvider(widget.recipeId));
    final languageCode = ref.watch(appLocaleProvider).languageCode;
    final value = story.value;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Light status bar icons on the dark photo.
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.ink,
        body: Stack(
          fit: .expand,
          children: [
            ShareBackdrop(photo: value?.photo),
            SafeArea(
              bottom: false,
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  ShareTopBar(story: value, onClose: _close),
                  // Read from the phone in a moment: How to make had it.
                  if (value != null)
                    Expanded(
                      child: Align(
                        alignment: .bottomCenter,
                        // Scrolls only when the phone's text is very large.
                        child: SingleChildScrollView(
                          child: _sheet(value, languageCode),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sheet(CookedStory story, String languageCode) {
    final screen = MediaQuery.sizeOf(context).height;
    final previewHeight = (screen - StoryLayout.pageWithoutPreview).clamp(
      StoryLayout.previewMinHeight,
      StoryLayout.previewHeight,
    );
    final sharer = ref.read(storySharerProvider);

    return ShareSheetPanel(
      preview: StoryPreview(
        pictureKey: _pictureKey,
        height: previewHeight,
        semanticLabel: _texts.sharePreview(story.dish.resolve(languageCode)),
        card: _card(story, languageCode),
      ),
      photoRow: SharePhotoRow(
        hasOwnPhoto: _ownPhoto != null,
        onTap: () => unawaited(_switchPhoto()),
      ),
      onInstagram: () => unawaited(_share(_toInstagram)),
      onOtherApp: () => unawaited(_share(sharer.toOtherApp)),
      onSave: () => unawaited(_share(sharer.save, isSave: true)),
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
