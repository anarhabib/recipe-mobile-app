import 'package:flutter/services.dart';
import 'package:logging/logging.dart';
import 'package:nush/core/errors/failure.dart';
import 'package:nush/core/errors/result.dart';
import 'package:nush/features/profile/data/sources/photo_credits_parser.dart';
import 'package:nush/features/profile/domain/entities/photo_credit.dart';
import 'package:nush/features/profile/domain/repositories/photo_credit_repository.dart';

/// Photo credits from `CREDITS.md`, which ships next to the photos.
class AssetPhotoCreditRepository implements PhotoCreditRepository {
  /// Tests pass their own [bundle] to feed in a broken file.
  new({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  static const creditsPath = '${PhotoCreditsParser.photoFolder}/CREDITS.md';

  static final _log = Logger('AssetPhotoCreditRepository');

  final AssetBundle _bundle;

  @override
  Future<Result<List<PhotoCredit>>> credits() async {
    try {
      final markdown = await _bundle.loadString(creditsPath);

      return Ok(PhotoCreditsParser.parse(markdown));
    } on FormatException catch (error) {
      _log.warning('Could not read the photo credits', error);

      return Err(DataFailure(error));
    }
  }
}
