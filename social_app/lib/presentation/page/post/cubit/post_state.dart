part of 'post_cubit.dart';

abstract class PostState {}

final class PostInitialState extends PostState {}

final class PostLoadingState extends PostState {
  final PageData<Post>? postsPage;

  PostLoadingState([this.postsPage]);
}

final class PostLoadedState extends PostState {
  final PageData<Post> postsPage;
  final String? userId;

  PostLoadedState(this.postsPage, [this.userId]);
}

class PostCreatedState extends PostState {}

class PostUpdateState extends PostState {}

class PostDeletedState extends PostState {}

final class PostErrorState extends PostState {
  final String error;

  PostErrorState(this.error);
}
