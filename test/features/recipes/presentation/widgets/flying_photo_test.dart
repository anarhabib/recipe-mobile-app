import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mise/core/theme/app_radii.dart';
import 'package:mise/features/recipes/presentation/widgets/flying_photo.dart';

const _size = Size(390, 420);
const _covered = 36.0;

Path _shape(double progress, {double covered = _covered}) {
  return FlyingPhotoClipper(
    progress: progress,
    covered: covered,
  ).getClip(_size);
}

void main() {
  test('on the card it is whole, with round corners', () {
    final shape = _shape(0);

    expect(shape.contains(const Offset(2, 2)), isFalse);
    expect(shape.contains(const Offset(388, 418)), isFalse);
    expect(shape.contains(const Offset(195, 418)), isTrue);
  });

  test('on the recipe it stops where the sheet starts', () {
    final shape = _shape(1);
    final sheet = AppRadii.sheet.toRRect(
      Rect.fromLTRB(0, _size.height - _covered, _size.width, 844),
    );

    for (var x = 1.0; x < _size.width; x += 4) {
      for (var y = 1.0; y < _size.height; y += 4) {
        final point = Offset(x, y);
        expect(shape.contains(point), !sheet.contains(point), reason: '$point');
      }
    }
  });

  test('halfway every corner is round', () {
    final shape = _shape(0.5);
    final bottom = _size.height - _covered / 2;

    for (final corner in [
      const Offset(2, 2),
      const Offset(388, 2),
      Offset(2, bottom - 2),
      Offset(388, bottom - 2),
    ]) {
      expect(shape.contains(corner), isFalse);
    }
    expect(shape.contains(Offset(195, bottom - 2)), isTrue);
  });

  test('without a sheet it ends as a plain rectangle', () {
    final shape = _shape(1, covered: 0);

    expect(shape.contains(const Offset(1, 1)), isTrue);
    expect(shape.contains(const Offset(389, 419)), isTrue);
  });
}
