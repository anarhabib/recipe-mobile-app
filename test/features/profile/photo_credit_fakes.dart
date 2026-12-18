import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';
import 'package:mise/features/profile/domain/entities/photo_credit.dart';
import 'package:mise/features/profile/domain/repositories/photo_credit_repository.dart';

/// A credit for the photo at [image].
PhotoCredit creditFor(String image) {
  return PhotoCredit(
    image: image,
    originalTitle: 'Original.jpg',
    originalLink: Uri.https('commons.wikimedia.org', '/wiki/Original.jpg'),
    author: 'Tubus',
    license: 'CC BY-SA 4.0',
    licenseLink: Uri.https('creativecommons.org', '/licenses/by-sa/4.0/'),
  );
}

/// Gives these credits, or fails while they are null.
class FakePhotoCredits implements PhotoCreditRepository {
  new([this.value]);

  List<PhotoCredit>? value;

  @override
  Future<Result<List<PhotoCredit>>> credits() async {
    final credits = value;

    return credits == null ? const Err(DataFailure()) : Ok(credits);
  }
}
