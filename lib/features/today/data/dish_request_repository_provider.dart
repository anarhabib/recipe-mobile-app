import 'package:nush/features/nutrition/data/repositories/supabase_ingredient_request_repository.dart';
import 'package:nush/features/nutrition/domain/repositories/ingredient_request_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

part 'dish_request_repository_provider.g.dart';

/// Where "I want this dish" goes: a name, as with a missing ingredient, into
/// the table `dish_requests`. Tests replace it.
@riverpod
IngredientRequestRepository dishRequestRepository(Ref ref) {
  return SupabaseIngredientRequestRepository(
    Supabase.instance.client,
    table: 'dish_requests',
  );
}
