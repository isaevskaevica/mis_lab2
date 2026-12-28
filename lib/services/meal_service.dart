import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/food_category.dart';
import '../models/meal.dart';
import '../models/recipe.dart';

class MealService {
  Future<List<dynamic>> _fetch(String endpoint, String key, [Map<String, String>? params]) async {
    final url = Uri.https('www.themealdb.com', '/api/json/v1/1/$endpoint', params);
    final response = await http.get(url);
    final data = jsonDecode(response.body);

    return data[key] ?? [];
  }

  Future<List<FoodCategory>> getCategories() async {
    final items = await _fetch('categories.php', 'categories');
    return items.map((item) => FoodCategory.fromJson(item)).toList();
  }

  Future<List<Meal>> getMeals(String category) async {
    final items = await _fetch('filter.php', 'meals', {'c': category});
    return items.map((item) => Meal.fromJson(item)).toList();
  }

  Future<List<Meal>> searchMeals(String query) async {
    final items = await _fetch('search.php', 'meals', {'s': query});
    return items.map((item) => Meal.fromJson(item)).toList();
  }

  Future<Recipe> getRecipe(String id) async {
    final items = await _fetch('lookup.php', 'meals', {'i': id});
    return Recipe.fromJson(items.first);
  }

  Future<Recipe> getRandomRecipe() async {
    final items = await _fetch('random.php', 'meals');
    return Recipe.fromJson(items.first);
  }
}