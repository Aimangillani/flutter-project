import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article.dart';

class NewsRepository {
  final String apiKey = "YOUR_API_KEY_HERE";

  Future<List<Article>> fetchNews() async {
    final response = await http.get(
      Uri.parse('https://newsapi.org/v2/top-headlines?country=us&apiKey=9526220cf3a74f66b0f47d2076e9593c'),
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return (body['articles'] as List).map((e) => Article.fromJson(e)).toList();
    } else {
      throw Exception("Failed to fetch news");
    }
  }

  Future<List<Article>> searchNews(String query) async {
    final response = await http.get(
      Uri.parse('https://newsapi.org/v2/everything?q=$query&apiKey=9526220cf3a74f66b0f47d2076e9593c'),
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return (body['articles'] as List).map((e) => Article.fromJson(e)).toList();
    } else {
      throw Exception("Failed to search news");
    }
  }
}
