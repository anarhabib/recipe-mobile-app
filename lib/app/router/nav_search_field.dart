import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:mise/app/router/nav_layout.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/widgets/pressable.dart';

/// The text field inside the open Search button, with a round close button.
///
/// It takes the keyboard when search opens, and gives it back and forgets
/// the text when search closes.
class NavSearchField extends StatefulWidget {
  const new({
    required this.isOpen,
    required this.onClose,
    required this.onChanged,
    super.key,
  });

  final bool isOpen;
  final VoidCallback onClose;

  /// Told every time the typed text changes, but not when closing clears it.
  final ValueChanged<String> onChanged;

  @override
  State<NavSearchField> createState() => _NavSearchFieldState();
}

class _NavSearchFieldState extends State<NavSearchField> {
  final _text = TextEditingController();
  final _focus = FocusNode();

  @override
  void didUpdateWidget(NavSearchField oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isOpen == oldWidget.isOpen) return;

    if (widget.isOpen) {
      unawaited(_takeKeyboard());
    } else {
      _focus.unfocus();
      _text.clear();
    }
  }

  /// The search page opens in the same frame and takes the focus at its end,
  /// so the field asks for it right after that.
  Future<void> _takeKeyboard() async {
    await WidgetsBinding.instance.endOfFrame;

    if (mounted && widget.isOpen) _focus.requestFocus();
  }

  @override
  void dispose() {
    _text.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const .only(left: AppSpacing.gap18, right: AppSpacing.gap8),
      child: Row(
        spacing: AppSpacing.gap10,
        children: [
          Icon(
            Icons.search,
            size: NavLayout.fieldIcon,
            color: colors.onSurfaceVariant,
          ),
          Expanded(
            child: TextField(
              controller: _text,
              focusNode: _focus,
              onChanged: widget.onChanged,
              style: theme.textTheme.bodyLarge,
              textInputAction: .search,
              decoration: InputDecoration(
                hintText: texts.navSearchHint,
                hintStyle: theme.textTheme.bodyLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
                border: InputBorder.none,
                isDense: true,
                // Makes the field 48 px tall, so it is easy to tap.
                contentPadding: const .symmetric(vertical: AppSpacing.gap14),
              ),
            ),
          ),
          Pressable(
            onTap: widget.onClose,
            semanticLabel: texts.navSearchClose,
            // The round button is drawn at 44 px inside a 48 px tap area.
            child: SizedBox.square(
              dimension: AppSpacing.tapTarget,
              child: Center(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: .circle,
                    color: colors.onSurface.withValues(
                      alpha: NavLayout.closeFill,
                    ),
                  ),
                  child: SizedBox.square(
                    dimension: NavLayout.closeButton,
                    child: Icon(
                      Icons.close,
                      size: NavLayout.closeIcon,
                      color: colors.onSurface,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
