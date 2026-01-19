import 'dart:async';
import 'dart:convert';

import '../models/post.dart';
import 'package:http/http.dart' as http;

class PostApi {
  static const _baseUrl = 'https://jsonplaceholder.typicode.com';

  static Future<List<Post>> fetchPosts() async {
    final response = await http.get(Uri.parse('$_baseUrl/posts'));

    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      // แปลงข้อมูลจาก List ของ Map ให้เป็น List ของ Post Objects
      return data.map((item) => Post.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load posts');
    }
  }

  static Future<Post> fetchPostDetail(int id) async {
    final response = await http.get(Uri.parse('$_baseUrl/posts/$id'));

    if (response.statusCode !=200) {
    
      throw Exception('Failed to load posts $id (${response.statusCode})');
    }
    final Map<String, dynamic> data = 
      jsonDecode(response.body) as  Map<String, dynamic>;
    return Post.fromJson(data);
  }

}