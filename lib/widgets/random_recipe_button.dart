import 'package:flutter/material.dart';

import '../screens/recipe_screen.dart';
import '../services/meal_api_service.dart';

class RandomRecipeButton extends StatelessWidget {
  const RandomRecipeButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.shuffle),
      tooltip: 'Рандом рецепт на денот',
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => RecipeScreen(
              title: 'Рандом рецепт на денот',
              recipe: MealApiService().getRandomRecipe(),
            ),
          ),
        );
      },
    );
  }
}
