class Recipe {
  final String name;
  final String image;
  final String instructions;
  final String youtube;
  final List<String> ingredients;

  Recipe({
    required this.name,
    required this.image,
    required this.instructions,
    required this.youtube,
    required this.ingredients,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    final List<String> ingredients = [];

    for (int i = 1; i <= 20; i++) {
      final String ingredient = json['strIngredient$i'] ?? '';
      final String measure = json['strMeasure$i'] ?? '';

      if (ingredient.trim().isNotEmpty) {
        ingredients.add('$measure $ingredient'.trim());
      }
    }

    return Recipe(
      name: json['strMeal'],
      image: json['strMealThumb'],
      instructions: json['strInstructions'] ?? '',
      youtube: json['strYoutube'] ?? '',
      ingredients: ingredients,
    );
  }
}