import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:social_app/data/datasource/local/auth_local_datasource.dart';
import 'package:social_app/data/datasource/remote/remote_comment_datasource.dart';
import 'package:social_app/data/model/comment_model.dart';
import 'package:social_app/domain/entity/comment.dart';
import 'package:social_app/domain/entity/page_data.dart';
import 'package:social_app/domain/repository/comment_repository.dart';

class CommentRepositoryImpl implements CommentRepository {
  final RemoteCommentDatasource remoteCommentDatasource;
  final AuthLocalDatasource authLocalDatasource;

  CommentRepositoryImpl({
    required this.remoteCommentDatasource,
    required this.authLocalDatasource,
  });

  @override
  Future<Either<Comment, String>> createComment(
      String content, String postId) async {
    try {
      final token = await authLocalDatasource.getAccessToken();
      final response = await remoteCommentDatasource.createComment(content,
          postId: postId, token: token!);

      if (response.success) {
        return left(CommentModel.fromMap(response.data!));
      } else {
        return right(response.message);
      }
    } catch (e) {
      return right(
          e is DioException ? 'Connection error' : 'Something went wrong');
    }
  }

  @override
  Future<Either<void, String>> deleteComment(String id) async {
    try {
      final token = await authLocalDatasource.getAccessToken();
      final response =
          await remoteCommentDatasource.deleteComment(id, token: token!);

      if (response.success) {
        return left(null);
      } else {
        return right(response.message);
      }
    } catch (e) {
      return right(
          e is DioException ? 'Connection error' : 'Something went wrong');
    }
  }

  @override
  Future<Either<PageData<Comment>, String>> getPostComments(String postId,
      {required int page, required int limit}) async {
    try {
      final token = await authLocalDatasource.getAccessToken();
      final response = await remoteCommentDatasource.getPostcomments(postId,
          token: token!, page: page, limit: limit);

      if (response.success) {
        return left(response.cast((e) => CommentModel.fromMap(e)));
      } else {
        return right(response.message);
      }
    } catch (e, s) {
      print(s);
      return right(
          e is DioException ? 'Connection error' : 'Something went wrong');
    }
  }

  @override
  Future<Either<Comment, String>> updateComment(
      String id, String content) async {
    try {
      final token = await authLocalDatasource.getAccessToken();
      final response = await remoteCommentDatasource.updateComment(id, content,
          token: token!);

      if (response.success) {
        return left(CommentModel.fromMap(response.data!));
      } else {
        return right(response.message);
      }
    } catch (e) {
      return right(
          e is DioException ? 'Connection error' : 'Something went wrong');
    }
  }
}
