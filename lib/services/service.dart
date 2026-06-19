import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import '../models/news.dart';

class ApiService {
  static const baseUrl = 'https://backend-app-olens-production.up.railway.app'; // base API

  static Future<String> uploadProfilePhoto(
      Uint8List bytes,
      String idToken,
      ) async {
    final uri = Uri.parse('$baseUrl/upload-profile');

    final request = http.MultipartRequest('POST', uri)
      ..headers['Authorization'] = 'Bearer $idToken'
      ..files.add(
        http.MultipartFile.fromBytes('file', bytes, filename: 'profile.jpg'),
      );

    final response = await http.Response.fromStream(await request.send());

    if (response.statusCode != 200) {
      throw Exception('Upload foto gagal (${response.statusCode})');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final url = data['secure_url'] as String?;
    if (url == null || url.isEmpty) {
      throw Exception('Respon server tidak berisi secure_url');
    }

    return url;
  }

  static Future<List<News>> searchNews(String query) async {
    final uri = Uri.parse('$baseUrl/search?q=$query');

    final res = await http.get(uri);

    if (res.statusCode == 200) {
      final data = json.decode(res.body);

      final List results = data['results'];

      return results.map((e) => News.fromJson(e)).toList();
    } else {
      throw Exception('Failed load news');
    }
  }

  static Future<News> scrapingTempo(String url) async {

    final response = await http.get(
      Uri.parse("$baseUrl/scrapingTempo?url=$url"),
    );

    final data = jsonDecode(response.body);

    print(response.body);

    return News.fromJson(data);
  }

  static Future<News> scrapingTribun(String url) async {

    final response = await http.get(
      Uri.parse("$baseUrl/scrapingTribun?url=$url"),
    );

    final data = jsonDecode(response.body);

    return News.fromJson(data);
  }

  static Future<News> scrapingDetik(News news) async {

    final response = await http.get(
      Uri.parse("$baseUrl/scrapingDetik?url=${Uri.encodeComponent(news.url)}"),
    );

    final data = jsonDecode(response.body);

    return News.fromJson(data);
  }

  static Future<News> scrapingDetik_url(String url) async {

    final response = await http.get(
      Uri.parse("$baseUrl/scrapingDetik?url=${Uri.encodeComponent(url)}"),
    );

    final data = jsonDecode(response.body);

    return News.fromJson(data);
  }

  static Future<News> scrapingKompas(String url) async {

    final response = await http.get(
      Uri.parse("$baseUrl/scrapingKompas?url=${Uri.encodeComponent(url)}"),
    );

    final data = jsonDecode(response.body);

    return News.fromJson(data);
  }

  static Future<List<News>> getPopularNews({String media = 'detik'}) async {
    final res = await http.get(
      Uri.parse('$baseUrl/popular_news_page?media=$media'),
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      final List results = data['data'] ?? [];
      return results.map((e) => News.fromJson(e)).toList();
    } else {
      throw Exception('Failed load popular news');
    }
  }

  static Future<Map<String, dynamic>> getData_homepage() async {
    final res = await http.get(Uri.parse('$baseUrl/homepage'));

    final data = jsonDecode(res.body);
    print(data);

    return data['data'];
  }

  // service untuk sentimen analisis
  static Future<Map<String, dynamic>> analyzeSentiment(List<String> text) async {
    final response = await http.post(
      Uri.parse("$baseUrl/sentiment_analyze"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "text": text
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode != 200){
      return {
        "success": false,
        "message": "Request gagal",
        "status_code": response.statusCode,
      };
    }

    return data;
  }


}