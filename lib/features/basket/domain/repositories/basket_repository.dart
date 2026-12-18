import 'package:mise/core/errors/result.dart';
import 'package:mise/features/basket/domain/entities/basket_entry.dart';

/// Where the basket's recipes come from.
abstract interface class BasketRepository {
  Future<Result<List<BasketEntry>>> entries();
}
