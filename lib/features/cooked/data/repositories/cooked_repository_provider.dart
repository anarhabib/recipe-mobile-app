import 'package:nush/core/photos/own_photo_remote.dart';
import 'package:nush/features/cooked/data/repositories/supabase_cooked_repository.dart';
import 'package:nush/features/cooked/domain/repositories/cooked_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

part 'cooked_repository_provider.g.dart';

/// Where the photos of cooked dishes are. Tests replace it, because they
/// have no internet.
@Riverpod(keepAlive: true)
CookedRepository cookedRepository(Ref ref) {
  return SupabaseCookedRepository(
    Supabase.instance.client,
    photos: ref.watch(cookedPhotoRemoteProvider),
  );
}
