import 'package:mise/core/errors/result.dart';
import 'package:mise/features/recipes/domain/entities/recipe_feedback.dart';

/// Takes what users think of the recipes. The app can only send it, never
/// read it back.
abstract interface class RecipeFeedbackRepository {
  Future<Result<void>> send(RecipeFeedback feedback);
}
