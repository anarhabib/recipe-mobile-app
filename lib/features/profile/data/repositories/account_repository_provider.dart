import 'package:mise/core/photos/own_photo_remote.dart';
import 'package:mise/features/profile/data/repositories/supabase_account_repository.dart';
import 'package:mise/features/profile/data/sources/avatar_remote.dart';
import 'package:mise/features/profile/domain/repositories/account_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

part 'account_repository_provider.g.dart';

/// Where accounts live. Tests replace it, because they have no internet.
@Riverpod(keepAlive: true)
AccountRepository accountRepository(Ref ref) {
  final client = Supabase.instance.client;

  return SupabaseAccountRepository(
    client,
    avatars: AvatarRemote(client),
    photos: ref.watch(ownPhotoRemoteProvider),
    cookedPhotos: ref.watch(cookedPhotoRemoteProvider),
  );
}
