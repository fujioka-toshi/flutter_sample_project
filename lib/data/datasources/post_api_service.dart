import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post_dto.dart';

class PostApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  /// Cloudflare 等の WAF が `Dart/...` などの UA を弾く端末・回線があるため、
  /// Accept / User-Agent を付与する。
  static const Map<String, String> _headers = {
    'Accept': 'application/json',
    'User-Agent':
        'Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36',
  };

  Future<List<PostDto>> fetchPosts() async {
    final response = await http.get(
      Uri.parse('$_baseUrl/posts'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final list = jsonDecode(response.body) as List<dynamic>;
      return list
          .map((e) => PostDto.fromJson(e as Map<String, dynamic>))
          .toList();
    }

    throw Exception('一覧取得失敗: ${response.statusCode}');
  }

  Future<PostDto?> fetchPostDetail(int id) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/posts/$id'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);

      if (json is Map<String, dynamic> && json.isEmpty) {
        return null;
      }

      return PostDto.fromJson(json as Map<String, dynamic>);
    }

    if (response.statusCode == 404) {
      return null;
    }

    throw Exception('詳細取得失敗: ${response.statusCode}');
  }
}