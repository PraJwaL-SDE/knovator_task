import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post_model.dart';

class PostRemoteDataSource {
  Future<List<PostModel>> fetchPosts(List<int> readIds) async {
    final res = await http.get(Uri.parse("https://jsonplaceholder.typicode.com/posts"));
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body) as List;
      return data
          .map((e) => PostModel.fromJson(
                e,
                readIds.contains(e['id']),
              ))
          .toList();
    }
    throw Exception("Network error");
  }

  Future<PostModel> fetchPostDetail(int id) async {
    final res = await http.get(Uri.parse("https://jsonplaceholder.typicode.com/posts/$id"));
    final json = jsonDecode(res.body);
    return PostModel.fromJson(json, true);
  }
}
