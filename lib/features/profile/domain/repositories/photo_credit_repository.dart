import 'package:mise/core/errors/result.dart';
import 'package:mise/features/profile/domain/entities/photo_credit.dart';

/// Where the app gets the credits of its photos.
abstract interface class PhotoCreditRepository {
  Future<Result<List<PhotoCredit>>> credits();
}
