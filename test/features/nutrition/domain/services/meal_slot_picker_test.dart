import 'package:flutter_test/flutter_test.dart';
import 'package:nush/features/nutrition/domain/entities/meal_slot.dart';
import 'package:nush/features/nutrition/domain/services/meal_slot_picker.dart';

void main() {
  const slots = {
    (0, 30): MealSlot.snack,
    (4, 59): MealSlot.snack,
    (5, 0): MealSlot.breakfast,
    (10, 59): MealSlot.breakfast,
    (11, 0): MealSlot.lunch,
    (15, 59): MealSlot.lunch,
    (16, 0): MealSlot.snack,
    (17, 0): MealSlot.dinner,
    (22, 59): MealSlot.dinner,
    (23, 0): MealSlot.snack,
  };

  for (final MapEntry(key: (hour, minute), value: slot) in slots.entries) {
    test('$hour:$minute is ${slot.name}', () {
      final time = DateTime(2026, 12, 18, hour, minute);

      expect(MealSlotPicker.at(time), slot);
    });
  }
}
