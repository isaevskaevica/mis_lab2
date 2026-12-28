import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/recipe.dart';

class RecipeScreen extends StatelessWidget {
  final Recipe recipe;

  const RecipeScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    const titleStyle = TextStyle(fontSize: 20, fontWeight: FontWeight.bold);

    return Scaffold(
      appBar: AppBar(title: const Text('Recipe details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              recipe.name,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Image.network(recipe.image),
            const SizedBox(height: 12),
            if (recipe.youtube.isNotEmpty)
              OutlinedButton.icon(
                onPressed: () => launchUrl(Uri.parse(recipe.youtube)),
                icon: const Icon(Icons.play_circle),
                label: const Text('Watch on YouTube'),
              ),
            const Text('Ingredients', style: titleStyle),
            for (final ingredient in recipe.ingredients)
              ListTile(
                dense: true,
                leading: const Icon(Icons.check),
                title: Text(ingredient),
              ),
            const Text('Instructions', style: titleStyle),
            Text(recipe.instructions),
          ],
        ),
      ),
    );
  }
}