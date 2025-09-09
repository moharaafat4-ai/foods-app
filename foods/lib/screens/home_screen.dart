import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'recipe_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final ApiService api = ApiService();

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("الوصفات")),
      body: FutureBuilder(
        future: api.fetchRecipes(),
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
                  fit: BoxFit.cover,
                ),
                title: Text(r['name']),
                subtitle: Text("التقييم: ${r['rating']} ⭐"),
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
