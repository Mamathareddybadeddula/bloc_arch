import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/post_model.dart';

class PostRepository {
  final String baseUrl = 'https://662fe36043b6a7dce30f3f71.mockapi.io/posts';

  Future<bool> createPost(PostModel post) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(post.toJson()),
    );

    return response.statusCode == 201;
  }
}
