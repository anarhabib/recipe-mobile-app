import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:http/http.dart';
import 'package:http/retry.dart';
import 'package:nush/core/photos/long_kept_files.dart';

/// The dish photos saved on the phone, so they show without internet.
///
/// It holds at most [_maxPhotos] files, about 15 MB. When it is full, the
/// photos that weren't seen for the longest time go first.
abstract final class PhotoCache {
  static const _maxPhotos = 120;

  /// A photo nobody looked at for this long is deleted.
  static const _unseenFor = Duration(days: 60);

  static final manager = CacheManager(
    Config(
      'dish_photos',
      maxNrOfCacheObjects: _maxPhotos,
      stalePeriod: _unseenFor,
      // A photo that fails is asked for again, up to three times.
      // A replaced photo has a new address (`?v=2`), so a saved one needs no
      // question whether it is still the newest.
      fileService: LongKeptFiles(
        RetryClient(Client(), whenError: (_, _) => true),
      ),
    ),
  );
}
