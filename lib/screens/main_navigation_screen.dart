import 'package:flutter/material.dart';
import '../repositories/recipe_repository.dart';
import 'favourites_tab.dart';
import 'home_tab.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  final RecipeRepository _repository = RecipeRepository();
  final Set<String> _favouriteIds = {};
  int _currentIndex = 0;

  void _toggleFavourite(String recipeId) {
    setState(() {
      if (_favouriteIds.contains(recipeId)) {
        _favouriteIds.remove(recipeId);
      } else {
        _favouriteIds.add(recipeId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final title = _currentIndex == 0 ? 'RecipeRadar' : 'Favourites';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFE85D04),
        foregroundColor: Colors.white,
        elevation: 3,
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _currentIndex == 0
                  ? Icons.restaurant_menu
                  : Icons.favorite,
              color: Colors.white,
              size: 22,
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
                color: Colors.white,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: [
          HomeTab(
            repository: _repository,
            favouriteIds: _favouriteIds,
            onFavouriteToggle: _toggleFavourite,
          ),
          FavouritesTab(
            repository: _repository,
            favouriteIds: _favouriteIds,
            onFavouriteToggle: _toggleFavourite,
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: const Color(0xFFE85D04),
        unselectedItemColor: Colors.grey.shade600,
        backgroundColor: Colors.white,
        elevation: 8,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.favorite_border),
                if (_favouriteIds.isNotEmpty)
                  Positioned(
                    right: -6,
                    top: -6,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Color(0xFFE85D04),
                        shape: BoxShape.circle,
                      ),
                      constraints:
                      const BoxConstraints(minWidth: 16, minHeight: 16),
                      child: Text(
                        '${_favouriteIds.length}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            activeIcon: const Icon(Icons.favorite),
            label: 'Favourites',
          ),
        ],
      ),
    );
  }
}