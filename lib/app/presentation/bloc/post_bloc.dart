import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/repository/post_repository.dart';

class PostEvent {}

class LoadPosts extends PostEvent {}

class LoadPostDetail extends PostEvent {
  final int id;
  LoadPostDetail(this.id);
}

class PostState {}

class PostLoading extends PostState {}

class PostLoaded extends PostState {
  final List<PostEntity> posts;
  final bool isFromCache;
  PostLoaded(this.posts, {this.isFromCache = false});
}

class PostDetailLoaded extends PostState {
  final PostEntity post;
  PostDetailLoaded(this.post);
}

class PostError extends PostState {
  final String msg;
  PostError(this.msg);
}

class PostBloc extends Bloc<PostEvent, PostState> {
  final PostRepository repo;

  PostBloc(this.repo) : super(PostLoading()) {
    on<LoadPosts>((event, emit) async {
      // First, try to load local posts immediately
      try {
        final localPosts = await repo.getLocalPosts();
        if (localPosts.isNotEmpty) {
          // Emit cached posts immediately
          emit(PostLoaded(localPosts, isFromCache: true));
        } else {
          emit(PostLoading());
        }
      } catch (e) {
        emit(PostLoading());
      }

      // Then fetch fresh posts from API in the background
      try {
        final freshPosts = await repo.refreshPostsFromAPI();
        emit(PostLoaded(freshPosts, isFromCache: false));
      } catch (e) {
        // If API fails and we already showed cached posts, don't show error
        if (state is! PostLoaded) {
          emit(PostError(e.toString()));
        }
        // Otherwise keep showing the cached posts
      }
    });

    on<LoadPostDetail>((event, emit) async {
      emit(PostLoading());
      try {
        final post = await repo.getPostDetail(event.id);
        emit(PostDetailLoaded(post));
      } catch (e) {
        emit(PostError(e.toString()));
      }
    });
  }
}
