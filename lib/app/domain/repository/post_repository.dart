import '../entities/post_entity.dart';

abstract class PostRepository {
  Future<List<PostEntity>> getPosts();
  Future<List<PostEntity>> getLocalPosts();
  Future<List<PostEntity>> refreshPostsFromAPI();
  Future<PostEntity> getPostDetail(int id);
  Future<void> markRead(int id);
}
