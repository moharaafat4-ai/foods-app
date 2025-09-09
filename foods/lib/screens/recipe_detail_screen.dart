import 'package:flutter/material.dart';
import '../services/api_service.dart';

class RecipeDetailScreen extends StatelessWidget {
  final int recipeId;
  final ApiService api = ApiService();

  RecipeDetailScreen({super.key, required this.recipeId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("تفاصيل الوصفة")),
      body: FutureBuilder<Map<String, dynamic>>(
        future: api.fetchRecipeById(recipeId),
        builder: (ctx, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(child: Text("خطأ: ${snap.error}"));
          }

          final recipe = snap.data!;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(recipe['image'], height: 200, fit: BoxFit.cover),
                const SizedBox(height: 16),
                Text(
                  recipe['name'],
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text("الوقت: ${recipe['cookTimeMinutes']} دقيقة"),
                const SizedBox(height: 16),
                const Text(
                  "المكونات:",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                ...List.generate(
                  (recipe['ingredients'] as List).length,
                  (i) => Text("- ${recipe['ingredients'][i]}"),
                ),
                const SizedBox(height: 16),
                const Text(
                  "الخطوات:",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                ...List.generate(
                  (recipe['instructions'] as List).length,
                  (i) => Text("${i + 1}. ${recipe['instructions'][i]}"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
