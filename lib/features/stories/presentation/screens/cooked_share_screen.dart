import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/routes.dart';
import 'package:mise/core/l10n/app_locale.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_colors.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/utils/widget_picture.dart';
import 'package:mise/core/widgets/app_toast.dart';
import 'package:mise/core/widgets/glass_icon_button.dart';
import 'package:mise/core/widgets/rise_in.dart';
import 'package:mise/features/stories/data/story_sharer_provider.dart';
import 'package:mise/features/stories/domain/entities/cooked_story.dart';
import 'package:mise/features/stories/presentation/providers/cooked_story_provider.dart';
import 'package:mise/features/stories/presentation/widgets/cooked_story_card.dart';
import 'package:mise/features/stories/presentation/widgets/share_backdrop.dart';
import 'package:mise/features/stories/presentation/widgets/share_done_header.dart';
import 'package:mise/features/stories/presentation/widgets/share_sheet_panel.dart';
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
  final GlobalKey _pictureKey = GlobalKey();

  /// True while a picture is made and sent, so a second tap waits.
  bool _isBusy = false;

  void _close() => context.goNamed(AppRoute.diary.name);

  /// Makes the 1080 × 1920 picture and hands it to [send].
  Future<void> _share(
    Future<bool> Function(Uint8List picture) send, {
    bool isSave = false,
  }) async {
    if (_isBusy) return;

    setState(() => _isBusy = true);
    final picture = await widgetPicture(
      _pictureKey,
      pixelRatio: StoryLayout.pixelRatio,
    );
    final isDone = picture != null && await send(picture);
    if (!mounted) return;

    setState(() => _isBusy = false);
    if (!isDone) return _tell(failed: true);
    if (isSave) _tell(failed: false);
  }

  void _tell({required bool failed}) {
    final texts = AppLocalizations.of(context);
    AppToast.show(
      context,
      title: failed ? texts.shareFailedTitle : texts.shareSavedTitle,
      message: failed ? texts.shareFailedText : texts.shareSavedText,
    );
  }

  /// Without Instagram, or before the app has its Facebook App ID, the
  /// phone's share sheet opens instead, which offers Instagram too.
  Future<bool> _toInstagram(Uint8List picture) async {
    final sharer = ref.read(storySharerProvider);
    if (await sharer.toInstagram(picture)) return true;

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
                  _TopBar(story: value, onClose: _close),
                  const Spacer(),
                  // Read from the phone in a moment: How to make had it.
                  if (value != null) _sheet(value, languageCode),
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
        semanticLabel: AppLocalizations.of(context)
            .sharePreview(story.dish.resolve(languageCode)),
        card: CookedStoryCard(story: story, languageCode: languageCode),
      ),
      onInstagram: () => unawaited(_share(_toInstagram)),
      onOtherApp: () => unawaited(_share(sharer.toOtherApp)),
      onSave: () => unawaited(_share(sharer.save, isSave: true)),
    );
  }
}

/// The close button and, once the recipe is read, "Enjoy your meal!".
class _TopBar extends StatelessWidget {
  const new({required this.story, required this.onClose});

  final CookedStory? story;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final story = this.story;

    return Padding(
      padding: const .fromLTRB(
        AppSpacing.screenSideWide,
        AppSpacing.screenTop,
        AppSpacing.screenSideWide,
        0,
      ),
      child: Column(
        crossAxisAlignment: .start,
        spacing: AppSpacing.gap18,
        children: [
          RiseIn(
            child: GlassIconButton(
              icon: Icons.close_rounded,
              semanticLabel: AppLocalizations.of(context).shareClose,
              onTap: onClose,
            ),
          ),
          if (story != null)
            RiseIn(
              order: 1,
              child: ShareDoneHeader(stepCount: story.stepCount),
            ),
        ],
      ),
    );
  }
}
