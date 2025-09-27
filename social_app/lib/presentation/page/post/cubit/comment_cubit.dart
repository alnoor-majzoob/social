import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/domain/entity/comment.dart';
import 'package:social_app/domain/entity/page_data.dart';
import 'package:social_app/domain/repository/comment_repository.dart';

part 'comment_state.dart';

class CommentCubit extends Cubit<CommentState> {
  final CommentRepository commentRepository;

  CommentCubit(this.commentRepository) : super(CommentInitialState());

  void fetchPostComments(String postId) async {
    emit(CommentLoadingState());
    final result =
        await commentRepository.getPostComments(postId, page: 0, limit: 10);
    result.fold(
      (pageData) {
        emit(CommentLoadedState(pageData, postId));
      },
      (error) {
        emit(CommentErrorState(error));
      },
    );
  }

  void goToNextPage() async {
    if (state is! CommentLoadedState) {
      return;
    }

    final prevState = (state as CommentLoadedState);
    final prevPageData = prevState.pageData;

    if (prevPageData.nextPage == null) {
      return;
    }

    emit(CommentLoadingState(prevPageData));
    final newPage = await commentRepository.getPostComments(prevState.postId,
        page: prevPageData.nextPage!, limit: prevPageData.limit);
    newPage.fold(
      (pageData) {
        emit(
          CommentLoadedState(
            pageData.copyWith(
              items: [...prevPageData.items, ...pageData.items],
            ),
            prevState.postId,
          ),
        );
      },
      (error) {
        emit(CommentErrorState(error));
        emit(CommentLoadedState(prevPageData, prevState.postId));
      },
    );
  }

  void deleteComment(String id, int index) {
    final prevState = (state as CommentLoadedState);
    final prevData = prevState.pageData;
    final comments = prevData.items;
    final commentIndex = comments.indexWhere((e) => e.id == id);
    final comment = comments.removeAt(commentIndex);

    emit(
      CommentLoadedState(
        prevData.copyWith(items: comments),
        prevState.postId,
      ),
    );
    commentRepository.deleteComment(id).catchError((e) {
      emit(CommentLoadedState(
        prevData.copyWith(
          items: comments..insert(commentIndex, comment),
        ),
        prevState.postId,
      ));
      return e;
    });
  }

  void createComment(String content) async {
    final prevState = (state as CommentLoadedState);
    final prevData = prevState.pageData;

    emit(CommentLoadingState(prevData));
    final result =
        await commentRepository.createComment(content, prevState.postId);
    result.fold(
      (comment) {
        emit(
          CommentLoadedState(
              prevData.copyWith(
                items: [...prevData.items, comment],
              ),
              prevState.postId),
        );
      },
      (error) {
        emit(CommentErrorState(error));
        emit(CommentLoadedState(prevData, prevState.postId));
      },
    );
  }
}
