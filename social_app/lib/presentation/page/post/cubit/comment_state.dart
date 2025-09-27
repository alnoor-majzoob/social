part of 'comment_cubit.dart';

abstract class CommentState {}

class CommentInitialState extends CommentState {}

class CommentLoadingState extends CommentState {
  final PageData<Comment>? prevData;

  CommentLoadingState([this.prevData]);
}

class CommentLoadedState extends CommentState {
  final PageData<Comment> pageData;
  final String postId;

  CommentLoadedState(this.pageData, this.postId);
}

class CommentErrorState extends CommentState {
  final String error;

  CommentErrorState(this.error);
}
