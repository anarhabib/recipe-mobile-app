import 'dart:async';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:nush/core/l10n/generated/app_localizations.dart';
import 'package:nush/core/theme/app_spacing.dart';
import 'package:nush/core/theme/app_typography.dart';
import 'package:nush/core/widgets/blur_swap.dart';
import 'package:nush/core/widgets/section_title.dart';
import 'package:nush/core/widgets/sheet_grab.dart';
import 'package:nush/core/widgets/wide_button.dart';
import 'package:nush/features/cooked/data/cooked_actions.dart';
import 'package:nush/features/own_recipes/presentation/widgets/own_recipe_photo_field.dart';

/// The user's photo before others see it: who will see it, and the button
/// that shares it. Pops with true once it is shared. When that fails it
/// stays open and says why.
class ShareCookedSheet extends StatefulWidget {
  const new({
    required this.photo,
    required this.onChangePhoto,
    required this.onShare,
    super.key,
  });

  final Uint8List photo;

  /// Gives another photo, or null when the user kept this one.
  final Future<Uint8List?> Function() onChangePhoto;
  final Future<CookedShareEnd> Function(Uint8List photo) onShare;

  @override
  State<ShareCookedSheet> createState() => _ShareCookedSheetState();
}

class _ShareCookedSheetState extends State<ShareCookedSheet> {
  late Uint8List _photo = widget.photo;
  CookedShareEnd? _end;
  var _isSending = false;

  Future<void> _change() async {
    if (_isSending) return;

    final photo = await widget.onChangePhoto();
    if (photo == null || !mounted) return;

    setState(() {
      _photo = photo;
      _end = null;
    });
  }

  Future<void> _share() async {
    if (_isSending) return;

    setState(() => _isSending = true);
    final end = await widget.onShare(_photo);
    if (!mounted) return;
    if (end == .done) return Navigator.of(context).pop(true);

    setState(() {
      _isSending = false;
      _end = end;
    });
  }

  String? _problemOf(AppLocalizations texts) {
    return switch (_end) {
      .noFood => texts.cookedNoFood,
      .failed => '${texts.communityFailed} ${texts.communityFailedMore}',
      .done || null => null,
    };
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final problem = _problemOf(texts);

    return SingleChildScrollView(
      padding: .fromLTRB(
        AppSpacing.screenSide,
        AppSpacing.gap10,
        AppSpacing.screenSide,
        AppSpacing.gap22 + MediaQuery.paddingOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        mainAxisSize: .min,
        spacing: AppSpacing.gap14,
        children: [
          const SheetGrab(),
          SectionTitle(texts.cookedShare),
          OwnRecipePhotoField(
            newPhoto: _photo,
            file: null,
            onTap: () => unawaited(_change()),
          ),
          Text(texts.cookedWhoSees, style: AppTypography.body),
          if (problem != null)
            Text(
              problem,
              style: AppTypography.labelStrong.copyWith(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          BlurSwap(
            child: WideButton(
              key: ValueKey(_isSending),
              label: _isSending ? texts.cookedSending : texts.cookedShare,
              onTap: () => unawaited(_share()),
            ),
          ),
        ],
      ),
    );
  }
}
