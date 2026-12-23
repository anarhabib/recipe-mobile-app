import 'package:nush/features/community/data/repositories/supabase_community_repository.dart';
import 'package:nush/features/community/data/sources/community_server.dart';
import 'package:nush/features/community/domain/repositories/community_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

part 'community_repository_provider.g.dart';

/// Where other users are. Tests replace it, because they have no internet.
@Riverpod(keepAlive: true)
CommunityRepository communityRepository(Ref ref) {
  return SupabaseCommunityRepository(CommunityServer(Supabase.instance.client));
}
