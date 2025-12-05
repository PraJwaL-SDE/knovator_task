import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/post_model.dart';

class PostLocalDataSource {
  static const String key = "posts_local";

  Future<List<PostModel>> getPosts() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(key);

    if (raw == null) return [];

    final list = jsonDecode(raw) as List;
    return list.map((e) => PostModel.fromJson(e, e['isRead'])).toList();
  }

  Future<void> savePosts(List<PostModel> posts) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = posts.map((e) => e.toJson()).toList();
    prefs.setString(key, jsonEncode(jsonList));
  }
}
