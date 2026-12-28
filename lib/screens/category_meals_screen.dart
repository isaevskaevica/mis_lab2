import 'package:material_ui/material_ui.dart';
import '../models/meal.dart';
import '../services/meal_service.dart';
import '../widgets/meal_tile.dart';
import 'recipe_screen.dart';

class CategoryMealsScreen extends StatefulWidget {
  final String categoryName;

  const CategoryMealsScreen({super.key, required this.categoryName});

  @override
  State<CategoryMealsScreen> createState() => _CategoryMealsScreenState();
}

class _CategoryMealsScreenState extends State<CategoryMealsScreen> {
  final MealService _service = MealService();
  List<Meal> _allMeals = [];
  List<Meal> _shownMeals = [];

  @override
  void initState() {
    super.initState();
    _getMeals();
  }

  void _getMeals() async {
    final meals = await _service.getMeals(widget.categoryName);
    if (!mounted) return;

    setState(() {
      _allMeals = meals;
      _shownMeals = meals;
    });
  }

  void _search(String text) async {
    if (text.isEmpty) {
      setState(() {
        _shownMeals = _allMeals;
      });
      return;
    }

    final found = await _service.searchMeals(text);
    if (!mounted) return;

    setState(() {
      _shownMeals = _allMeals
          .where((meal) => found.any((result) => result.id == meal.id))
          .toList();
    });
  }

  void _openRecipe(String id) async {
    final recipe = await _service.getRecipe(id);
    if (!mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => RecipeScreen(recipe: recipe)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.categoryName} meals')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Search meals',
                border: OutlineInputBorder(),
              ),
              onSubmitted: _search,
            ),
          ),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.all(8),
              children: [
                for (final meal in _shownMeals)
                  MealTile(meal: meal, onTap: () => _openRecipe(meal.id)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}