import 'package:mise/features/recipes/data/repositories/supabase_recipe_feedback_repository.dart';
import 'package:mise/features/recipes/domain/repositories/recipe_feedback_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

part 'recipe_feedback_repository_provider.g.dart';

/// Where feedback about recipes goes. Tests replace it, because they have no
/// internet.
@riverpod
RecipeFeedbackRepository recipeFeedbackRepository(Ref ref) {
  return SupabaseRecipeFeedbackRepository(Supabase.instance.client);
}
