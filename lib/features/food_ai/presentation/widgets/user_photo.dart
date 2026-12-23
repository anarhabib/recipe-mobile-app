import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:nush/core/theme/app_radii.dart';

/// The photo the user just took, as wide as the page.
class UserPhoto extends StatelessWidget {
  const new({required this.photo, this.isLow = false, super.key});

  final Uint8List photo;

  /// Leaves more room below it, for an answer.
  final bool isLow;

  static const _square = 1.0;
  static const _low = 1.6;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: AppRadii.card,
      child: AspectRatio(
        aspectRatio: isLow ? _low : _square,
        child: Image.memory(
          photo,
          fit: .cover,
          gaplessPlayback: true,
          excludeFromSemantics: true,
        ),
      ),
    );
  }
}
