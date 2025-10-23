import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';
import 'dart:convert';
import '../post_model.dart';

final logger = Logger(
  printer: PrettyPrinter(
    methodCount: 0,
    errorMethodCount: 5,
    lineLength: 80,
    colors: true,
    printEmojis: true,
    dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
  ),
);

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  static final Map<String, String> _headers = {
    'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36',
    'Accept': 'application/json',
    'Accept-Language': 'en-US,en;q=0.9',
    'Content-Type': 'application/json',
  };

  // GET - Fetch all posts
  static Future<List<Post>> fetchPosts() async {
    try {
      logger.i('GET: Fetching all posts...');
      final response = await http.get(
        Uri.parse('$baseUrl/posts'),
        headers: _headers,
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        logger.i('✓ GET Success: Received ${response.body.length} bytes');
        List jsonResponse = json.decode(response.body);
        final posts = jsonResponse.map((post) => Post.fromJson(post)).toList();
        logger.d('Parsed ${posts.length} posts');
        return posts;
      } else {
        logger.e('✗ GET Failed: Status ${response.statusCode}');
        throw Exception('Failed to load posts: Status ${response.statusCode}');
      }
    } catch (e) {
      logger.e('✗ GET Error', error: e);
      throw Exception('Network error: $e');
    }
  }

  // GET - Fetch single post by ID
  static Future<Post> fetchPost(int id) async {
    try {
      logger.i('GET: Fetching post #$id...');
      final response = await http.get(
        Uri.parse('$baseUrl/posts/$id'),
        headers: _headers,
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        logger.i('✓ GET Success: Received post #$id');
        return Post.fromJson(json.decode(response.body));
      } else {
        logger.e('✗ GET Failed: Status ${response.statusCode}');
        throw Exception('Failed to load post: Status ${response.statusCode}');
      }
    } catch (e) {
      logger.e('✗ GET Error', error: e);
      throw Exception('Network error: $e');
    }
  }

  // POST - Create new post
  static Future<Post> createPost(Post post) async {
    try {
      logger.i('POST: Creating new post...');
      final response = await http.post(
        Uri.parse('$baseUrl/posts'),
        headers: _headers,
        body: json.encode(post.toJson()),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 201) {
        final jsonResponse = json.decode(response.body);
        logger.i('✓ POST Success: Created post with ID ${jsonResponse['id']}');
        return Post.fromJson(jsonResponse);
      } else {
        logger.e('✗ POST Failed: Status ${response.statusCode}');
        throw Exception('Failed to create post: Status ${response.statusCode}');
      }
    } catch (e) {
      logger.e('✗ POST Error', error: e);
      throw Exception('Network error: $e');
    }
  }

  // PUT - Update existing post
  static Future<Post> updatePost(Post post) async {
    try {
      logger.i('PUT: Updating post #${post.id}...');
      final response = await http.put(
        Uri.parse('$baseUrl/posts/${post.id}'),
        headers: _headers,
        body: json.encode(post.toJson()),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        logger.i('✓ PUT Success: Updated post #${post.id}');
        return Post.fromJson(json.decode(response.body));
      } else {
        logger.e('✗ PUT Failed: Status ${response.statusCode}');
        throw Exception('Failed to update post: Status ${response.statusCode}');
      }
    } catch (e) {
      logger.e('✗ PUT Error', error: e);
      throw Exception('Network error: $e');
    }
  }

  // DELETE - Delete post
  static Future<void> deletePost(int id) async {
    try {
      logger.i('DELETE: Deleting post #$id...');
      final response = await http.delete(
        Uri.parse('$baseUrl/posts/$id'),
        headers: _headers,
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        logger.i('✓ DELETE Success: Deleted post #$id');
      } else {
        logger.e('✗ DELETE Failed: Status ${response.statusCode}');
        throw Exception('Failed to delete post: Status ${response.statusCode}');
      }
    } catch (e) {
      logger.e('✗ DELETE Error', error: e);
      throw Exception('Network error: $e');
    }
  }
}
