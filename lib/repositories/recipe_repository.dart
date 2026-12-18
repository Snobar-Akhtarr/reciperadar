import '../data/sample_recipes.dart';
import '../models/recipe.dart';

class RecipeRepository {
  List<Recipe> getAllRecipes() {
    return sampleRecipes;
  }

  List<String> getCategories() {
    final categories = sampleRecipes.map((r) => r.category).toSet().toList();
    return ['All', ...categories];
  }

  List<Recipe> filterRecipes({
    required List<Recipe> source,
    String query = '',
    String category = 'All',
  }) {
    final q = query.trim().toLowerCase();
    return source.where((recipe) {
      final matchesQuery =
          q.isEmpty || recipe.name.toLowerCase().contains(q);
      final matchesCategory =
          category == 'All' || recipe.category == category;
      return matchesQuery && matchesCategory;
    }).toList();
  }

  List<Recipe> getFavouriteRecipes(Set<String> favouriteIds) {
    return sampleRecipes
        .where((recipe) => favouriteIds.contains(recipe.id))
        .toList();
  }
}