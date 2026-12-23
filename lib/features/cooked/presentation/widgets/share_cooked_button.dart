import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/widgets/blur_swap.dart';
import 'package:mise/features/cooked/presentation/open_cooks.dart';
import 'package:mise/features/cooked/presentation/share_cooked.dart';
import 'package:mise/features/stories/presentation/widgets/share_glass_button.dart';

/// "Share on Nush" on the page after cooking. Once the photo is shared, it
/// opens the page with everybody's photos.
class ShareCookedButton extends ConsumerStatefulWidget {
  const new({required this.recipeId, required this.photo, super.key});

  final String recipeId;

  /// The photo the user took for their story. Null asks for one.
  final Uint8List? photo;

  @override
  ConsumerState<ShareCookedButton> createState() => _ShareCookedButtonState();
}

class _ShareCookedButtonState extends ConsumerState<ShareCookedButton> {
  var _isShared = false;

  /// True until the sheet is closed, so a second tap waits.
  var _isBusy = false;

  Future<void> _tap() async {
    if (_isShared) return await openCooks(context, widget.recipeId);
    if (_isBusy) return;

    _isBusy = true;
    final isShared = await shareCooked(
      context,
      ref,
      widget.recipeId,
      taken: widget.photo,
    );
    _isBusy = false;
    if (isShared && mounted) setState(() => _isShared = true);
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);

    return BlurSwap(
      child: ShareGlassButton(
        key: ValueKey(_isShared),
        label: _isShared ? texts.cookedShared : texts.cookedShare,
        onTap: () => unawaited(_tap()),
      ),
    );
  }
}
