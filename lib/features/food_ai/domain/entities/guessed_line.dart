import 'package:freezed_annotation/freezed_annotation.dart';

part 'guessed_line.freezed.dart';

/// An ingredient the AI named and the weight it judged.
@freezed
abstract class GuessedLine with _$GuessedLine {
  const factory({required String ingredientId, required double grams}) =
      _GuessedLine;
}
