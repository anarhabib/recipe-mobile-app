import 'package:mise/core/errors/result.dart';
import 'package:mise/features/basket/domain/entities/basket_entry.dart';
import 'package:mise/features/basket/domain/repositories/basket_repository.dart';

/// Nothing is stored yet, so every start begins with an empty basket.
/// Phase 3 replaces it with one that reads from the phone.
class FakeBasketRepository implements BasketRepository {
  const new();

  @override
  Future<Result<List<BasketEntry>>> entries() async => const Ok([]);
}
