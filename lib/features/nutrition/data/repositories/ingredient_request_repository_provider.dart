import 'package:mise/features/nutrition/data/repositories/supabase_ingredient_request_repository.dart';
import 'package:mise/features/nutrition/domain/repositories/ingredient_request_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

part 'ingredient_request_repository_provider.g.dart';

/// Where requests for missing ingredients go. Tests replace it, because they
/// have no internet.
@riverpod
IngredientRequestRepository ingredientRequestRepository(Ref ref) {
  return SupabaseIngredientRequestRepository(Supabase.instance.client);
}
