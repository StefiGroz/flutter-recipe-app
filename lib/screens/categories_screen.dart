import 'package:flutter/material.dart';

import '../models/category.dart';
import '../services/meal_api_service.dart';
import '../widgets/category_card.dart';
import '../widgets/random_recipe_button.dart';
import '../widgets/search_field.dart';
import 'meals_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  List<Category> _categories = [];
  String _query = '';
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final categories = await MealApiService().getCategories();
      if (!mounted) return;
      setState(() {
        _categories = categories;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Не може да се вчитаат категориите.';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Категории'),
        actions: const [RandomRecipeButton()],
      ),
      body: Column(
        children: [
          SearchField(
            hint: 'Пребарај категорија...',
            onChanged: (value) => setState(() => _query = value),
          ),
          Expanded(child: _buildList()),
        ],
      ),
    );
  }

  Widget _buildList() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_error!),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: _loadCategories,
              child: const Text('Обиди се повторно'),
            ),
          ],
        ),
      );
    }

    final filtered = _categories
        .where((c) => c.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    if (filtered.isEmpty) {
      return const Center(child: Text('Нема таква категорија.'));
    }

    return ListView.builder(
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        final category = filtered[index];
        return CategoryCard(
          category: category,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => MealsScreen(category: category.name),
              ),
            );
          },
        );
      },
    );
  }
}
