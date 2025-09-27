import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:social_app/domain/entity/page_data.dart';
import 'package:social_app/domain/entity/post.dart';
import 'package:social_app/domain/repository/post_repository.dart';

part 'post_state.dart';

class PostCubit extends Cubit<PostState> {
  final PostRepository postRepository;

  PostCubit(this.postRepository) : super(PostInitialState());

  PageData<Post>? prevData;

  void fetchUserPosts(String userId) async {
    emit(PostLoadingState());
    final result =
        await postRepository.getUserPosts(userId, page: 0, limit: 10);
    result.fold(
      (postsPage) {
        emit(PostLoadedState(postsPage, userId));
      },
      (error) {
        emit(PostErrorState(error));
      },
    );
  }

  void goToNextPage() async {
    if (state is! PostLoadedState) {
      return;
    }

    final prevState = (state as PostLoadedState);
    final prevDataData = prevState.postsPage;

    if (prevDataData.nextPage == null) {
      return;
    }

    emit(PostLoadingState(prevDataData));

    Either<PageData<Post>, String> newPage;

    if (prevState.userId != null) {
      newPage = await postRepository.getUserPosts(prevState.userId!,
          page: prevDataData.nextPage!, limit: prevDataData.limit);
    } else {
      newPage = await postRepository.getTimelinePosts(
          page: prevDataData.nextPage!, limit: prevDataData.limit);
    }

    newPage.fold(
      (pageData) {
        emit(
          PostLoadedState(
            pageData.copyWith(
              items: [...prevDataData.items, ...pageData.items],
            ),
            prevState.userId,
          ),
        );
      },
      (error) {
        emit(PostErrorState(error));
        emit(PostLoadedState(prevDataData, prevState.userId));
      },
    );
  }

  void fetchTimelinePosts() async {
    emit(PostLoadingState());
    final result = await postRepository.getTimelinePosts(page: 0, limit: 10);
    result.fold(
      (postsPage) {
        emit(PostLoadedState(postsPage));
      },
      (error) {
        emit(PostErrorState(error));
      },
    );
  }

  void createPost(String caption, String imagePath) async {
    prevData = prevData ??
        (state is PostLoadedState
            ? (state as PostLoadedState).postsPage
            : null);
    final posts = prevData?.items;

    emit(PostLoadingState());
    final result = await postRepository.createPost(caption, imagePath);
    result.fold(
      (post) {
        emit(PostCreatedState());
        if (prevData != null) {
          emit(
            PostLoadedState(
              prevData!.copyWith(
                items: [post, ...posts!],
              ),
            ),
          );
        } else {
          emit(
            PostLoadedState(
              PageData<Post>.empty().copyWith(
                items: [post],
              ),
            ),
          );
        }
      },
      (error) {
        emit(PostErrorState(error));
        emit(PostLoadedState(prevData ?? PageData.empty()));
      },
    );
  }

  void deletePost(String id) async {
    final prevData = (state as PostLoadedState).postsPage;
    final posts = prevData.items;
    final postIndex = posts.indexWhere((e) => e.id == id);
    final post = posts.removeAt(postIndex);

    emit(
      PostLoadedState(
        prevData.copyWith(items: posts),
      ),
    );
    postRepository.deletePost(id).catchError((e) {
      emit(PostLoadedState(
        prevData.copyWith(
          items: posts..insert(postIndex, post),
        ),
      ));
      return e;
    });
  }

  void updatePost(String id, {String? caption, String? imagePath}) async {
    final prevData =
        state is PostLoadedState ? (state as PostLoadedState).postsPage : null;
    final posts = prevData?.items;

    emit(PostLoadingState());
    final result = await postRepository.updatedPost(id,
        caption: caption, imagePath: imagePath);
    result.fold(
      (post) {
        emit(PostUpdateState());
        if (prevData != null) {
          emit(
            PostLoadedState(
              prevData.copyWith(
                items: [post, ...posts!],
              ),
            ),
          );
        } else {
          emit(
            PostLoadedState(
              PageData<Post>.empty().copyWith(
                items: [post],
              ),
            ),
          );
        }
      },
      (error) {},
    );
  }

  void toggleLike(Post post, [int? index]) {
    final newPost = post.copyWith(
      likeByMe: !post.likeByMe,
      likes: post.likeByMe ? post.likes - 1 : post.likes + 1,
    );

    final prevPage = (state as PostLoadedState).postsPage;
    final posts = prevPage.items;
    final postIndex = index ?? posts.indexOf(post);
    posts.removeAt(postIndex);
    posts.insert(postIndex, newPost);

    emit(
      PostLoadedState(
        prevPage.copyWith(items: posts),
      ),
    );
    postRepository.toggleLike(post.id).catchError((error) {
      final posts = prevPage.items;
      posts.removeAt(postIndex);
      posts.insert(postIndex, post);

      PostLoadedState(
        prevPage.copyWith(items: posts),
      );
      return error;
    });
  }

  void createNew() {
    final prevData =
        state is PostLoadedState ? (state as PostLoadedState).postsPage : null;
    emit(PostInitialState());
    emit(PostLoadedState(prevData ?? PageData.empty()));
  }
}
