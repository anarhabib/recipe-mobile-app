import 'dart:io';

import 'package:mise/core/errors/result.dart';
import 'package:mise/features/profile/data/repositories/asset_photo_credit_repository.dart';
import 'package:mise/features/profile/data/sources/photo_credits_parser.dart';
import 'package:mise/features/profile/domain/entities/photo_credit.dart';
import 'package:mise/features/profile/domain/repositories/photo_credit_repository.dart';

/// The real photo credits, read straight from disk.
///
/// The asset bundle reads files in real time, which a widget test's fake
/// clock never passes, so the screen would stay on loading.
class DiskPhotoCredits implements PhotoCreditRepository {
  @override
  Future<Result<List<PhotoCredit>>> credits() async {
    final text = File(AssetPhotoCreditRepository.creditsPath)
        .readAsStringSync();

    return Ok(PhotoCreditsParser.parse(text));
  }
}
