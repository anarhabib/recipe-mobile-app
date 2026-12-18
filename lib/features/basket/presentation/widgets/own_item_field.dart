import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/l10n/generated/app_localizations.dart';
import 'package:mise/core/theme/app_palette.dart';
import 'package:mise/core/theme/app_spacing.dart';
import 'package:mise/core/theme/app_typography.dart';
import 'package:mise/core/widgets/pressable.dart';
import 'package:mise/features/basket/presentation/widgets/basket_layout.dart';

/// The list's first row, where the user types their own things to buy. The
/// keyboard stays open after each one, so several can follow.
class OwnItemField extends StatefulWidget {
  const new({required this.onAdd, super.key});

  final ValueChanged<String> onAdd;

  @override
  State<OwnItemField> createState() => _OwnItemFieldState();
}

class _OwnItemFieldState extends State<OwnItemField> {
  final _text = TextEditingController();
  final _focus = FocusNode();

  /// Adds what was typed. With nothing typed, it closes the keyboard.
  void _submit() {
    final name = _text.text.trim();
    if (name.isEmpty) return _focus.unfocus();

    widget.onAdd(name);
    _text.clear();
  }

  @override
  void dispose() {
    _text.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // The add button belongs to the field: a tap on it doesn't count as a
    // tap outside, which closes the keyboard.
    return TextFieldTapRegion(
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: AppPalette.of(context).track)),
        ),
        child: Row(
          spacing: AppSpacing.gap12,
          children: [
            // Stands in the column of the ticks.
            Icon(
              Icons.add_rounded,
              size: BasketLayout.tick,
              color: Theme.of(context).colorScheme.primary,
            ),
            Expanded(
              child: _Input(text: _text, focus: _focus, onSubmit: _submit),
            ),
            _AddButton(text: _text, onTap: _submit),
          ],
        ),
      ),
    );
  }
}

class _Input extends StatelessWidget {
  const new({required this.text, required this.focus, required this.onSubmit});

  final TextEditingController text;
  final FocusNode focus;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return TextField(
      controller: text,
      focusNode: focus,
      style: AppTypography.label.copyWith(color: colors.onSurface),
      textCapitalization: .sentences,
      textInputAction: .done,
      // Instead of onSubmitted, which would close the keyboard.
      onEditingComplete: onSubmit,
      onTapOutside: (_) => focus.unfocus(),
      inputFormatters: [
        LengthLimitingTextInputFormatter(BasketLayout.ownItemLength),
      ],
      decoration: InputDecoration(
        hintText: AppLocalizations.of(context).ownItemHint,
        hintStyle: AppTypography.label.copyWith(color: colors.onSurfaceVariant),
        border: InputBorder.none,
        isDense: true,
        // Makes the field 48 px tall, so it is easy to tap.
        contentPadding: const .symmetric(vertical: AppSpacing.gap16),
      ),
    );
  }
}

/// Its place is kept while the field is empty, so the text doesn't move.
class _AddButton extends StatelessWidget {
  const new({required this.text, required this.onTap});

  final TextEditingController text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: AppSpacing.tapTarget,
      // Rebuilds only this button while the user types.
      child: ValueListenableBuilder(
        valueListenable: text,
        builder: (context, value, _) {
          if (value.text.trim().isEmpty) return const SizedBox.shrink();

          return Pressable(
            onTap: onTap,
            semanticLabel: AppLocalizations.of(context).ownItemAdd,
            child: Icon(
              Icons.check_rounded,
              size: BasketLayout.tick,
              color: Theme.of(context).colorScheme.primary,
            ),
          );
        },
      ),
    );
  }
}
