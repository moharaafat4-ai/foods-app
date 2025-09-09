import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'recipe_detail_screen.dart';

class CategoriesScreen extends StatelessWidget {
  final ApiService api = ApiService();

  CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("الأقسام")),
      body: FutureBuilder<List<String>>(
        future: api.fetchCategories(), // بيرجع List<String>
        builder: (ctx, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(child: Text("خطأ: ${snap.error}"));
          }

          final categories = snap.data!;
          return ListView.builder(
            itemCount: categories.length,
            itemBuilder: (c, i) {
              final cat = categories[i]; // مجرد String
              return ListTile(
                title: Text(cat), // مش محتاج ['name']
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => RecipesByCategoryScreen(category: cat),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

class RecipesByCategoryScreen extends StatelessWidget {
  final String category;
  final ApiService api = ApiService();

  RecipesByCategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: FutureBuilder(
        future: api.fetchRecipesByCategory(category),
        builder: (ctx, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(child: Text("خطأ: ${snap.error}"));
          }

          final recipes = snap.data as List;
          return ListView.builder(
            itemCount: recipes.length,
            itemBuilder: (c, i) {
              final r = recipes[i];
              return ListTile(
                leading: Image.network(
                  r['image'],
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
                title: Text(r['name']), // في DummyJSON الوصفة اسمها name
                subtitle: Text("وقت التحضير: ${r['cookTimeMinutes']} دقيقة"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => RecipeDetailScreen(recipeId: r['id']),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
