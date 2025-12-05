import '../../domain/entities/post_entity.dart';
import '../../domain/repository/post_repository.dart';
import '../datasources/post_local_ds.dart';
import '../datasources/post_remote_ds.dart';
import '../models/post_model.dart';

class PostRepositoryImpl implements PostRepository {
  final PostLocalDataSource local;
  final PostRemoteDataSource remote;

  PostRepositoryImpl(this.local, this.remote);

  @override
  Future<List<PostEntity>> getPosts() async {
    try {
      // Try to fetch from remote API
      final localPosts = await local.getPosts();
      final readIds = localPosts.where((e) => e.isRead).map((e) => e.id).toList();

      final remotePosts = await remote.fetchPosts(readIds);

      // Save fetched posts to local storage
      await local.savePosts(remotePosts);
      return remotePosts;
    } catch (e) {
      // If API call fails, return cached posts from local storage
      final cachedPosts = await local.getPosts();
      if (cachedPosts.isNotEmpty) {
        return cachedPosts;
      }
      // If no cached posts available, rethrow the error
      rethrow;
    }
  }

  /// Get local posts immediately without waiting for API
  Future<List<PostEntity>> getLocalPosts() async {
    return await local.getPosts();
  }

  /// Fetch fresh posts from API and save to local storage
  Future<List<PostEntity>> refreshPostsFromAPI() async {
    try {
      final localPosts = await local.getPosts();
      final readIds = localPosts.where((e) => e.isRead).map((e) => e.id).toList();

      final remotePosts = await remote.fetchPosts(readIds);

      // Save fetched posts to local storage
      await local.savePosts(remotePosts);
      return remotePosts;
    } catch (e) {
      // Silently fail - we already have local posts shown
      rethrow;
    }
  }

  @override
  Future<PostEntity> getPostDetail(int id) async {
    final detail = await remote.fetchPostDetail(id);
    markRead(id);
    return detail;
  }

  @override
  Future<void> markRead(int id) async {
    final list = await local.getPosts();
    final updated = list.map((e) {
      if (e.id == id) return PostModel(id: e.id, title: e.title, body: e.body, isRead: true);
      return e;
    }).toList();

    await local.savePosts(updated);
  }
}
