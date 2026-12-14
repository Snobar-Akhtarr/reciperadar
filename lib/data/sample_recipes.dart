import '../models/recipe.dart';

const List<Recipe> sampleRecipes = [
  Recipe(
    id: '1',
    name: 'Spaghetti Carbonara',
    category: 'Pasta',
    area: 'Italian',
    imageUrl: 'assets/images/carbonara.jpg',
    ingredients: [
      '400g spaghetti',
      '150g pancetta',
      '4 egg yolks',
      '100g parmesan',
      'Black pepper',
      'Salt',
    ],
    instructions:
    'Boil the spaghetti until al dente. Fry pancetta until crisp. Whisk egg yolks with parmesan and pepper. Combine hot pasta with pancetta, remove from heat, then stir in egg mixture quickly. Serve immediately with extra parmesan.',
  ),
  Recipe(
    id: '2',
    name: 'Chicken Tikka Masala',
    category: 'Curry',
    area: 'Indian',
    imageUrl: 'assets/images/tikka_masala.jpg',
    ingredients: [
      '500g chicken breast',
      '1 cup yogurt',
      '2 tbsp tikka masala paste',
      '1 onion',
      '400g tomato puree',
      '100ml cream',
      'Coriander leaves',
    ],
    instructions:
    'Marinate chicken in yogurt and tikka paste for 1 hour. Grill until charred. Saute onion, add tomato puree and remaining masala. Simmer 10 minutes, add cream, then fold in chicken. Garnish with coriander and serve with rice.',
  ),
  Recipe(
    id: '3',
    name: 'Fluffy Pancakes',
    category: 'Breakfast',
    area: 'American',
    imageUrl: 'assets/images/pancakes.jpg',
    ingredients: [
      '1 cup flour',
      '2 tbsp sugar',
      '2 tsp baking powder',
      '1 egg',
      '1 cup milk',
      '2 tbsp melted butter',
      'Pinch of salt',
    ],
    instructions:
    'Whisk flour, sugar, baking powder and salt. In another bowl mix egg, milk and melted butter. Combine gently, do not overmix. Heat a non-stick pan, pour 1/4 cup batter, cook until bubbles form, flip and cook 1 more minute.',
  ),
  Recipe(
    id: '4',
    name: 'Salmon Nigiri Sushi',
    category: 'Seafood',
    area: 'Japanese',
    imageUrl: 'assets/images/sushi.jpg',
    ingredients: [
      '2 cups sushi rice',
      '300g fresh salmon',
      '3 tbsp rice vinegar',
      '1 tbsp sugar',
      '1 tsp salt',
      'Wasabi',
    ],
    instructions:
    'Cook sushi rice and season with vinegar, sugar and salt. Slice salmon into thin pieces. Shape rice into small ovals with wet hands. Place salmon on top, press lightly, and serve with wasabi and soy sauce.',
  ),
  Recipe(
    id: '5',
    name: 'Margherita Pizza',
    category: 'Pizza',
    area: 'Italian',
    imageUrl: 'assets/images/pizza.jpg',
    ingredients: [
      '1 pizza base',
      '1/2 cup tomato sauce',
      '150g mozzarella',
      'Fresh basil leaves',
      '2 tbsp olive oil',
      'Salt and pepper',
    ],
    instructions:
    'Spread tomato sauce on the pizza base. Tear mozzarella and scatter on top. Bake at 220°C for 10 to 12 minutes until crust is golden. Finish with basil leaves, olive oil, salt and pepper.',
  ),
  Recipe(
    id: '6',
    name: 'Classic Beef Burger',
    category: 'Fast Food',
    area: 'American',
    imageUrl: 'assets/images/burger.jpg',
    ingredients: [
      '400g ground beef',
      '4 burger buns',
      '4 cheese slices',
      '1 tomato',
      'Lettuce leaves',
      '1 onion',
      'Ketchup and mayo',
    ],
    instructions:
    'Shape beef into 4 patties and season well. Grill 3 to 4 minutes per side, adding cheese on top in the last minute. Toast buns, layer lettuce, patty, tomato, onion and sauces. Serve hot.',
  ),
];