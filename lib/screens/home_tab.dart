import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../repositories/recipe_repository.dart';
import '../widgets/category_chips.dart';
import '../widgets/empty_state.dart';
import '../widgets/recipe_card.dart';
import '../widgets/search_field.dart';
import 'recipe_detail_screen.dart';

class HomeTab extends StatefulWidget {
  final RecipeRepository repository;
  final Set<String> favouriteIds;
  final ValueChanged<String> onFavouriteToggle;

  const HomeTab({
    super.key,
    required this.repository,
    required this.favouriteIds,
    required this.onFavouriteToggle,
  });

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String _selectedCategory = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearFilters() {
    setState(() {
      _query = '';
      _selectedCategory = 'All';
      _searchController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final allRecipes = widget.repository.getAllRecipes();
    final categories = widget.repository.getCategories();
    final filtered = widget.repository.filterRecipes(
      source: allRecipes,
      query: _query,
      category: _selectedCategory,
    );

    final width = MediaQuery.of(context).size.width;
    final crossAxisCount = width >= 900 ? 4 : (width >= 600 ? 3 : 2);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: SearchField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            onClear: () {
              _searchController.clear();
              setState(() => _query = '');
            },
          ),
        ),
        CategoryChips(
          categories: categories,
          selectedCategory: _selectedCategory,
          onSelected: (cat) => setState(() => _selectedCategory = cat),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: filtered.isEmpty
              ? EmptyState(
            icon: Icons.search_off,
            title: 'No recipes found',
            subtitle:
            'Try a different keyword or clear the filters to see all recipes.',
            actionLabel: 'Clear Filters',
            onAction: _clearFilters,
          )
              : GridView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: width < 360 ? 0.68 : 0.72,
            ),
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final recipe = filtered[index];
              final isFav = widget.favouriteIds.contains(recipe.id);
              return RecipeCard(
                recipe: recipe,
                isFavourite: isFav,
                onFavouriteToggle: () => widget.onFavouriteToggle(recipe.id),
                onTap: () => _openDetail(context, recipe, isFav),
              );
            },
          ),
        ),
      ],
    );
  }

  void _openDetail(BuildContext context, Recipe recipe, bool isFav) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RecipeDetailScreen(
          recipe: recipe,
          initialFavourite: isFav,
          onFavouriteToggle: () => widget.onFavouriteToggle(recipe.id),
        ),
      ),
    );
  }
}