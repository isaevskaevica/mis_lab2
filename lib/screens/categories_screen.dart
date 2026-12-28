import 'package:material_ui/material_ui.dart';
import '../models/food_category.dart';
import '../services/meal_service.dart';
import '../widgets/category_card.dart';
import 'category_meals_screen.dart';
import 'recipe_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final MealService _service = MealService();
  List<FoodCategory> _allCategories = [];
  List<FoodCategory> _shownCategories = [];

  @override
  void initState() {
    super.initState();
    _getCategories();
  }

  void _getCategories() async {
    final categories = await _service.getCategories();
    if (!mounted) return;

    setState(() {
      _allCategories = categories;
      _shownCategories = categories;
    });
  }

  void _search(String text) {
    setState(() {
      _shownCategories = _allCategories
          .where((category) => category.name.toLowerCase().contains(text.toLowerCase()))
          .toList();
    });
  }

  void _openRandomRecipe() async {
    final recipe = await _service.getRandomRecipe();
    if (!mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => RecipeScreen(recipe: recipe)),
    );
  }

  void _openCategory(String name) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CategoryMealsScreen(categoryName: name)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal categories'),
        actions: [
          IconButton(
            onPressed: _openRandomRecipe,
            icon: const Icon(Icons.casino),
            tooltip: 'Random recipe',
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Search categories',
                border: OutlineInputBorder(),
              ),
              onChanged: _search,
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                for (final category in _shownCategories)
                  CategoryCard(
                    category: category,
                    onTap: () => _openCategory(category.name),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}