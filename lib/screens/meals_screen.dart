import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api_service.dart';
import '../widgets/meal_card.dart';
import '../widgets/random_recipe_button.dart';
import '../widgets/search_field.dart';
import 'recipe_screen.dart';

class MealsScreen extends StatefulWidget {
  final String category;

  const MealsScreen({super.key, required this.category});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  final _api = MealApiService();
  late Future<List<Meal>> _meals;

  @override
  void initState() {
    super.initState();
    _meals = _api.getMealsByCategory(widget.category);
  }

  void _search(String query) {
    setState(() {
      _meals = query.trim().isEmpty
          ? _api.getMealsByCategory(widget.category)
          : _api.searchMeals(query.trim(), widget.category);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category),
        actions: const [RandomRecipeButton()],
      ),
      body: Column(
        children: [
          SearchField(hint: 'Пребарај јадење...', onChanged: _search),
          Expanded(
            child: FutureBuilder<List<Meal>>(
              future: _meals,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return const Center(
                    child: Text('Не може да се вчитаат јадењата.'),
                  );
                }
                final meals = snapshot.data!;
                if (meals.isEmpty) {
                  return const Center(child: Text('Нема пронајдени јадења.'));
                }
                return _buildGrid(meals);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGrid(List<Meal> meals) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.8,
      ),
      itemCount: meals.length,
      itemBuilder: (context, index) {
        final meal = meals[index];
        return MealCard(
          meal: meal,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => RecipeScreen(
                  title: 'Рецепт',
                  recipe: _api.getRecipeById(meal.id),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
