import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../repositories/recipe_repository.dart';
import '../widgets/empty_state.dart';
import '../widgets/recipe_card.dart';
import 'recipe_detail_screen.dart';

class FavouritesTab extends StatelessWidget {
  final RecipeRepository repository;
  final Set<String> favouriteIds;
  final ValueChanged<String> onFavouriteToggle;

  const FavouritesTab({
    super.key,
    required this.repository,
    required this.favouriteIds,
    required this.onFavouriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    final favourites = repository.getFavouriteRecipes(favouriteIds);
    final width = MediaQuery.of(context).size.width;
    final crossAxisCount = width >= 900 ? 4 : (width >= 600 ? 3 : 2);

    if (favourites.isEmpty) {
      return const EmptyState(
        icon: Icons.favorite_border,
        title: 'No favourites yet',
        subtitle:
        'Tap the heart icon on any recipe to save it here for quick access.',
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: width < 360 ? 0.68 : 0.72,
      ),
      itemCount: favourites.length,
      itemBuilder: (context, index) {
        final recipe = favourites[index];
        return RecipeCard(
          recipe: recipe,
          isFavourite: true,
          onFavouriteToggle: () => onFavouriteToggle(recipe.id),
          onTap: () => _openDetail(context, recipe),
        );
      },
    );
  }

  void _openDetail(BuildContext context, Recipe recipe) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RecipeDetailScreen(
          recipe: recipe,
          initialFavourite: true,
          onFavouriteToggle: () => onFavouriteToggle(recipe.id),
        ),
      ),
    );
  }
}