import 'package:nush/features/community/data/repositories/supabase_family_repository.dart';
import 'package:nush/features/community/data/sources/community_server.dart';
import 'package:nush/features/community/domain/repositories/family_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

part 'family_repository_provider.g.dart';

/// Where families are. Tests replace it, because they have no internet.
@Riverpod(keepAlive: true)
FamilyRepository familyRepository(Ref ref) {
  return SupabaseFamilyRepository(CommunityServer(Supabase.instance.client));
}
