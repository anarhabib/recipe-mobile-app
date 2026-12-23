import 'package:flutter/widgets.dart';
import 'package:nush/app/opening/opening_photos.dart';
import 'package:nush/core/photos/photo_source.dart';

/// One try to load the first screen's photos, and whether that is enough to
/// open the app.
class OpeningLoad {
  /// The app doesn't wait for one or two photos: something nice stands in
  /// for them, and they are tried again later.
  static const _mostMissing = 2;

  /// Null until it is known which photos the first screen shows.
  int? _wanted;
  var _loaded = 0;

  /// False while the recipes themselves are missing.
  bool get hasRecipes => _wanted != null;

  bool get isEnough {
    final wanted = _wanted;

    return wanted != null && hasEnough(wanted: wanted, loaded: _loaded);
  }

  /// Someone who used the app before has recipes and photos on the phone.
  /// Without internet the app opens and shows what is there. Only with no
  /// photo at all does it wait.
  bool canOpen({required bool hasSavedRecipes}) {
    return isEnough || (hasSavedRecipes && hasRecipes && _loaded > 0);
  }

  /// With nearly everything missing there is no internet, so a screen of few
  /// photos must also have more there than missing.
  static bool hasEnough({required int wanted, required int loaded}) {
    final missing = wanted - loaded;

    return missing == 0 || (missing <= _mostMissing && loaded > missing);
  }

  /// Ends when every one of [photos] is loaded or has failed.
  Future<void> run(
    BuildContext context,
    Set<PhotoRequest> photos,
    PhotoSource source,
  ) async {
    _wanted = photos.length;
    await Future.wait([
      for (final (:file, :size) in photos)
        _loadOne(context, source(file, size)),
    ]);
  }

  Future<void> _loadOne(BuildContext context, ImageProvider photo) async {
    var hasFailed = false;
    await precacheImage(photo, context, onError: (_, _) => hasFailed = true);

    if (!hasFailed) _loaded++;
  }
}
