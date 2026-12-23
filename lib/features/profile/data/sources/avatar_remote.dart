import 'dart:math';
import 'dart:typed_data';

import 'package:mise/features/profile/domain/services/avatar_url.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// The photos users picked for their profile. Each user has a folder with
/// their id, and only the newest photo stays in it.
///
/// Every method throws an [Exception] when the server refuses or can't be
/// reached.
class AvatarRemote {
  const new(this._client);

  /// Long names that nobody can guess: the bucket is public.
  static const _nameLength = 24;
  static const _letters = 'abcdefghijklmnopqrstuvwxyz0123456789';
  static final _random = Random.secure();

  final SupabaseClient _client;

  StorageFileApi get _files => _client.storage.from(AvatarUrl.bucket);

  /// Uploads [jpeg] and shows it on the profile, or takes the photo away
  /// when it is null. The files before it go last, so the profile never
  /// points to one that isn't there.
  Future<void> replace(String userId, Uint8List? jpeg) async {
    final old = await _namesOf(userId);
    final name = jpeg == null ? null : _newName();
    if (jpeg != null) {
      await _files.uploadBinary(
        '$userId/$name',
        jpeg,
        fileOptions: const FileOptions(contentType: 'image/jpeg'),
      );
    }

    await _client.rpc<void>('set_profile_photo', params: {'p_photo': name});
    await _remove(userId, old);
  }

  Future<void> removeAll(String userId) async {
    await _remove(userId, await _namesOf(userId));
  }

  Future<List<String>> _namesOf(String userId) async {
    return [for (final file in await _files.list(path: userId)) file.name];
  }

  Future<void> _remove(String userId, List<String> names) async {
    if (names.isEmpty) return;

    await _files.remove([for (final name in names) '$userId/$name']);
  }

  static String _newName() {
    final letters = [
      for (var index = 0; index < _nameLength; index++)
        _letters[_random.nextInt(_letters.length)],
    ];

    return '${letters.join()}.jpg';
  }
}
