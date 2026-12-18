import 'package:mise/core/errors/result.dart';
import 'package:mise/features/basket/domain/entities/basket_entry.dart';

/// Where the basket's recipes come from, and where changes are saved.
abstract interface class BasketRepository {
  Future<Result<List<BasketEntry>>> entries();

  /// Replaces everything that was saved with [entries].
  Future<Result<void>> save(List<BasketEntry> entries);
}
