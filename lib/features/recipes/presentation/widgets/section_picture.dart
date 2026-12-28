import 'package:material_ui/material_ui.dart';
import 'package:nush/core/widgets/recipe_photo.dart';
import 'package:nush/features/recipes/domain/entities/meal_category.dart';
import 'package:nush/features/recipes/domain/entities/recipe.dart';
import 'package:nush/features/recipes/presentation/widgets/section_icon.dart';

/// The round picture of a section of Discover: the photo of one of its
/// dishes, or an icon for the sections that are about the user.
class SectionPicture extends StatelessWidget {
  const new({
    required this.category,
    required this.cover,
    required this.size,
    super.key,
  });

  final MealCategory category;

  /// The dish whose photo stands for the section, if it has one.
  final Recipe? cover;
  final double size;

  @override
  Widget build(BuildContext context) {
    final icon = switch (category) {
      .pantry => Icons.kitchen_outlined,
      .friends => Icons.group_outlined,
      .goals => Icons.track_changes_rounded,
      _ => null,
    };

    if (icon == null) {
      return RecipePhoto(
        image: cover?.image,
        fallbackColors: [
          for (final color in cover?.plateColors ?? const <int>[]) Color(color),
        ],
        size: size,
        ringWidth: 0,
        shadows: const [],
      );
    }

    return SectionIcon(icon: icon, size: size);
  }
}
