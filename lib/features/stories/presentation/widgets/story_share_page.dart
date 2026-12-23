import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/layout/app_layout.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/utils/widget_picture.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/core/widgets/content_width.dart';
import 'package:mise/core/widgets/pull_down_to_close.dart';
import 'package:mise/features/stories/data/story_sharer_provider.dart';
import 'package:mise/features/stories/presentation/widgets/share_backdrop.dart';
import 'package:mise/features/stories/presentation/widgets/share_sheet_panel.dart';
import 'package:mise/features/stories/presentation/widgets/share_top_bar.dart';
import 'package:mise/features/stories/presentation/widgets/story_layout.dart';
import 'package:mise/features/stories/presentation/widgets/story_preview.dart';

/// The page every story card is shared from: a blurred dish photo, the
/// close button and the sheet, which sends the [card] to Instagram Stories,
/// to another app or to the phone's photos (`docs/DESIGN.md` §7).
class StorySharePage extends ConsumerStatefulWidget {
  const new({
    required this.card,
    required this.cardName,
    required this.onClose,
    this.photo,
    this.header,
    this.option,
    this.extraButton,
    this.stickerParts,
    this.link,
    super.key,
  });

  /// Null while its numbers are read: then only the close button shows.
  final Widget? card;

  /// What a screen reader says the card is about, such as the dish.
  final String cardName;
  final VoidCallback onClose;

  /// The dish behind the sheet. Null shows only the dark background.
  final String? photo;

  /// A title over the photo, such as "Enjoy your meal!".
  final Widget? header;

  /// What can be changed on the card, such as the photo on it.
  final Widget? option;

  /// Another way to share, under the main button.
  final Widget? extraButton;

  /// For a card whose background and small card go to Instagram apart, so
  /// the small one can be moved there: where the two are drawn.
  final ({GlobalKey background, GlobalKey sticker})? stickerParts;

  /// The web page of the dish. It is copied when the card goes to Instagram,
  /// which only lets the user add a link by hand.
  final Uri? link;

  @override
  ConsumerState<StorySharePage> createState() => _StorySharePageState();
}

class _StorySharePageState extends ConsumerState<StorySharePage> {
  final GlobalKey _pictureKey = GlobalKey();

  /// True while a picture is made and sent, so a second tap waits.
  bool _isBusy = false;

  AppLocalizations get _texts => AppLocalizations.of(context);

  Future<Uint8List?> _pictureOf(GlobalKey key) {
    return widgetPicture(key, pixelRatio: StoryLayout.pixelRatio);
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

  void _tell(String title, String message) {
    AppToast.show(context, title: title, message: message);
  }

  /// Without Instagram the phone's share sheet opens instead.
  Future<bool> _toInstagram(Uint8List picture) async {
    final sharer = ref.read(storySharerProvider);
    final parts = widget.stickerParts;
    final background = parts == null
        ? picture
        : await _pictureOf(parts.background);
    final sticker = parts == null ? null : await _pictureOf(parts.sticker);
    if (background != null &&
        await sharer.toInstagram(background, sticker: sticker)) {
      await _copyLink();

      return true;
    }

    return await sharer.toOtherApp(picture);
  }

  Future<void> _copyLink() async {
    final link = widget.link;
    if (link == null) return;

    await Clipboard.setData(ClipboardData(text: link.toString()));
    if (mounted) _tell(_texts.linkCopiedTitle, _texts.linkCopiedText);
  }

  /// What the page has left for the preview.
  double get _previewHeight {
    final others =
        StoryLayout.pageWithoutPreview +
        (widget.header == null ? 0 : StoryLayout.headerRoom) +
        (widget.option == null ? 0 : StoryLayout.optionRoom) +
        (widget.extraButton == null ? 0 : StoryLayout.extraRoom);

    return (MediaQuery.sizeOf(context).height - others).clamp(
      StoryLayout.previewMinHeight,
      StoryLayout.previewHeight,
    );
  }

  @override
  Widget build(BuildContext context) {
    final card = widget.card;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Light status bar icons on the dark photo.
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.ink,
        body: PullDownToClose(
          onClose: widget.onClose,
          child: Stack(
            fit: .expand,
            children: [
              ShareBackdrop(photo: widget.photo),
              SafeArea(
                bottom: false,
                child: Column(
                  crossAxisAlignment: .stretch,
                  children: [
                    ShareTopBar(onClose: widget.onClose, header: widget.header),
                    if (card != null)
                      Expanded(
                        child: Align(
                          alignment: .bottomCenter,
                          // Scrolls only when the phone's text is very large.
                          child: SingleChildScrollView(
                            child: ContentWidth(
                              maxWidth: AppLayout.sheetMax,
                              child: _sheet(card),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sheet(Widget card) {
    final sharer = ref.read(storySharerProvider);

    return ShareSheetPanel(
      preview: StoryPreview(
        pictureKey: _pictureKey,
        height: _previewHeight,
        semanticLabel: _texts.sharePreview(widget.cardName),
        card: card,
      ),
      option: widget.option,
      extraButton: widget.extraButton,
      onInstagram: () => unawaited(_share(_toInstagram)),
      onOtherApp: () => unawaited(_share(sharer.toOtherApp)),
      onSave: () => unawaited(_share(sharer.save, isSave: true)),
    );
  }
}
