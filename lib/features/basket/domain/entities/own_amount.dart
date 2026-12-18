import 'package:freezed_annotation/freezed_annotation.dart';

part 'own_amount.freezed.dart';

/// How much of their own item the user wants, such as 2 packs or 1.5 kg.
@freezed
abstract class OwnAmount with _$OwnAmount {
  const factory(double value, OwnUnit unit) = _OwnAmount;
}

/// What an [OwnAmount] counts. The names are saved on the phone, so they
/// must not change.
enum OwnUnit { piece, pack, gram, kilogram, millilitre, litre }
