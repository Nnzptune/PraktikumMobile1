import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:praktikum/models/posts.dart'; // Sesuaikan dengan path import di gambar

class PostApi {
  // Ganti _baseUrl dengan yang ada di gambar dan tambahkan placeholder untuk token
  static const String _baseUrl = 'https://api-post.banjarmasinkota.xyz/api/posts';

  // GET: Ambil semua posts
  Future<List<Post>> fetchPosts() async {
    final response = await http.get(
      Uri.parse(_baseUrl),
      // Tambahkan headers otorisasi seperti di gambar
      headers: {'Authorization': 'Bearer API_5ahEI1iGFbKLljvtWDvkE1UBTiFdEqtl'},
    );

    print('Fetch Posts Response: ${response.statusCode} - ${response.body}');

    if (response.statusCode == 200) {
      final decodedResponse = jsonDecode(response.body);

      // Handle different response formats seperti di gambar
      if (decodedResponse is Map<String, dynamic>) {
        // Jika response dibungkus, coba key umum
        dynamic body;
        if (decodedResponse.containsKey('data')) {
          body = decodedResponse['data'];
        } else if (decodedResponse.containsKey('posts')) {
          body = decodedResponse['posts'];
        } else if (decodedResponse.containsKey('results')) {
          body = decodedResponse['results'];
        } else {
          throw Exception('Unknown response format: ${response.body}');
        }

        // Jika body adalah list
        if (body is List) {
          return body.map((json) => Post.fromJson(json)).toList();
        } else {
          throw Exception('Invalid response format: ${response.body}');
        }
      } else if (decodedResponse is List) {
        // Jika response langsung berupa list
        return decodedResponse.map((json) => Post.fromJson(json)).toList();
      } else {
        throw Exception('Invalid response format: ${response.body}');
      }
    } else {
      throw Exception('Failed to load posts. Status: ${response.statusCode}');
    }
  }

  // POST: Tambah Post baru
  Future<Post> createPost(Post post) async {
    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: {
        'Content-Type': 'application/json',
        // Tambahkan headers otorisasi seperti di gambar
        'Authorization': 'Bearer API_5ahEI1iGFbKLljvtWDvkE1UBTiFdEqtl',
      },
      body: jsonEncode(post.toJson()),
    );

    print('Create Response: ${response.statusCode} - ${response.body}'); // Tambah logging

    if (response.statusCode == 201 || response.statusCode == 200) {
      final decodedResponse = jsonDecode(response.body);

      // Handle different response formats seperti di gambar
      if (decodedResponse is Map<String, dynamic>) {
        // Jika response dibungkus, coba key umum
        if (decodedResponse.containsKey('data')) {
          return Post.fromJson(decodedResponse['data']);
        } else if (decodedResponse.containsKey('post')) {
          return Post.fromJson(decodedResponse['post']);
        } else {
          // Coba parse response langsung
          return Post.fromJson(decodedResponse);
        }
      } else {
        throw Exception('Invalid response format: ${response.body}');
      }
    } else {
      throw Exception(
          'Failed to create post. Status: ${response.statusCode} - Body: ${response.body}');
    }
  }

  // PUT: Update Post
  Future<Post> updatePost(Post post) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/${post.id}'),
      headers: {
        'Content-Type': 'application/json',
        // Tambahkan headers otorisasi seperti di gambar
        'Authorization': 'Bearer API_5ahEI1iGFbKLljvtWDvkE1UBTiFdEqtl',
      },
      body: jsonEncode(post.toJson()),
    );

    print('Update Response: ${response.statusCode} - ${response.body}'); // Tambah logging

    // Di gambar, penanganan update menerima 200 atau 201
    if (response.statusCode == 200 || response.statusCode == 201) {
      final decodedResponse = jsonDecode(response.body);

      // Handle different response formats seperti di gambar
      if (decodedResponse is Map<String, dynamic>) {
        // Jika response dibungkus, coba key umum
        if (decodedResponse.containsKey('data')) {
          return Post.fromJson(decodedResponse['data']);
        } else if (decodedResponse.containsKey('post')) {
          return Post.fromJson(decodedResponse['post']);
        } else {
          // Coba parse response langsung
          return Post.fromJson(decodedResponse);
        }
      } else {
        throw Exception('Invalid response format: ${response.body}');
      }
    } else {
      throw Exception(
          'Failed to update post. Status: ${response.statusCode} - Body: ${response.body}');
    }
  }

  // DELETE: Hapus Post
  Future<void> deletePost(int id) async {
    final response = await http.delete(
      Uri.parse('$_baseUrl/$id'),
      headers: {
        // Tambahkan headers otorisasi seperti di gambar
        'Authorization': 'Bearer API_5ahEI1iGFbKLljvtWDvkE1UBTiFdEqtl',
      },
    );

    print('Delete Response: ${response.statusCode}'); // Tambah logging

    if (response.statusCode == 200) {
      return;
    } else {
      throw Exception('Failed to delete post. Status: ${response.statusCode}');
    }
  }
}