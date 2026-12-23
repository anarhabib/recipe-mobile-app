import 'package:nush/features/food_ai/data/repositories/supabase_food_ai_repository.dart';
import 'package:nush/features/food_ai/domain/repositories/food_ai_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

part 'food_ai_repository_provider.g.dart';

/// Who asks the AI. Tests replace it, because they have no internet.
@riverpod
FoodAiRepository foodAiRepository(Ref ref) {
  return SupabaseFoodAiRepository(Supabase.instance.client.functions);
}
