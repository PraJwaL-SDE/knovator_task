import '../entities/post_entity.dart';
import '../repository/post_repository.dart';

class GetPostsUseCase {
  final PostRepository repo;

  GetPostsUseCase(this.repo);

  Future<List<PostEntity>> call() => repo.getPosts();
}
