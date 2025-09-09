import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "https://dummyjson.com",
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  /// جلب الأقسام كـ Strings
  Future<List<String>> fetchCategories() async {
    final res = await _dio.get("/recipes/tags");
    if (res.statusCode == 200) {
      return List<String>.from(res.data);
    }
    throw Exception("فشل تحميل الأقسام");
  }

  /// جلب جميع الوصفات
  Future<List<dynamic>> fetchRecipes() async {
    final res = await _dio.get("/recipes");
    if (res.statusCode == 200) {
      return res.data['recipes'];
    }
    throw Exception("فشل تحميل الوصفات");
  }

  /// جلب وصفات حسب قسم
  Future<List<dynamic>> fetchRecipesByCategory(String category) async {
    final res = await _dio.get("/recipes/tag/$category");
    if (res.statusCode == 200) {
      return res.data['recipes'];
    }
    throw Exception("فشل تحميل وصفات القسم");
  }

  /// جلب وصفة واحدة
  Future<Map<String, dynamic>> fetchRecipeById(int id) async {
    final res = await _dio.get("/recipes/$id");
    if (res.statusCode == 200) {
      return res.data;
    }
    throw Exception("فشل تحميل الوصفة");
  }

  /// البحث عن وصفات
  Future<List<dynamic>> searchRecipes(String query) async {
    final res = await _dio.get(
      "/recipes/search",
      queryParameters: {'q': query},
    );
    if (res.statusCode == 200) {
      return res.data['recipes'];
    }
    throw Exception("فشل البحث عن الوصفات");
  }
}
