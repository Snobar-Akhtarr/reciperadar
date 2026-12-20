# 🍳 RecipeRadar

A responsive Flutter recipe app with live search, category filtering, detailed recipe views, and a shared favourites system.

## ✨ Features (Week 1 + Week 2)

- 🔍 **Instant Search:** Filters recipes by name as you type (`TextField` + `setState`)
- 🏷️ **Category Filter Chips:** Filter by Pasta, Curry, Breakfast, Seafood, Pizza, Fast Food
- ❤️ **Favourites System:** Toggle hearts on cards and detail screen with live badge count
- 🔄 **Shared State:** Favourites stored in parent `MainNavigationScreen` so Home & Favourites tabs stay in sync
- 📱 **Responsive Grid:** 2 columns on phones, 3 on tablets, 4 on wide screens
- 🧱 **Clean Architecture:** Business logic separated into `RecipeRepository`
- ⚡ **Offline-Ready Images:** Local assets in `assets/images/`

## 📸 Screenshots

| Search Results | Recipe Detail |
| :---: | :---: |
| ![Search](assets/screenshots/search_results.png) | ![Detail](assets/screenshots/detail_favourite.png) |

| Favourites Tab | Empty State |
| :---: | :---: |
| ![Favourites](assets/screenshots/favourites_tab.png) | ![Empty](assets/screenshots/empty_state.png) |

## 🛠️ Built With

- Flutter & Dart
- Material Design 3
- `StatefulWidget`, `setState`, `Navigator.push`, `BottomNavigationBar`

## 🚀 How to Run

```bash
git clone https://github.com/Snobar-Akhtarr/reciperadar.git
cd reciperadar
flutter pub get
flutter run
