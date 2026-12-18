import 'package:mise/features/profile/data/repositories/asset_photo_credit_repository.dart';
import 'package:mise/features/profile/domain/repositories/photo_credit_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'photo_credit_repository_provider.g.dart';

/// Where the app gets the credits of its photos.
@riverpod
PhotoCreditRepository photoCreditRepository(Ref ref) {
  return AssetPhotoCreditRepository();
}
