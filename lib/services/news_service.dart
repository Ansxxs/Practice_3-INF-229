import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class NewsService {
  static const String _baseUrl = 'https://newsapi.org/v2';
  static const String _apiKey = 'a9be6829cc874d2abdf2f59db8ef7f65';

  Future<NewsResponse> getTopHeadlines({
    String country = 'us',
    String category = 'business',
  }) async {
    final url =
        '$_baseUrl/top-headlines?country=$country&category=$category&apiKey=$_apiKey';

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return NewsResponse.fromJson(jsonData);
      } else {
        throw Exception('Failed to load news: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load news: $e');
    }
  }

  Future<NewsResponse> getNewsByCategory(String category) async {
    return getTopHeadlines(category: category.toLowerCase());
  }
}