import 'dart:io';

import 'package:nush/core/errors/result.dart';
import 'package:nush/features/profile/data/repositories/asset_photo_credit_repository.dart';
import 'package:nush/features/profile/data/sources/photo_credits_parser.dart';
import 'package:nush/features/profile/domain/entities/photo_credit.dart';
import 'package:nush/features/profile/domain/repositories/photo_credit_repository.dart';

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
