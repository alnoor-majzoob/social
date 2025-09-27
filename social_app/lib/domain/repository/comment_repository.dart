import 'package:fpdart/fpdart.dart';
import 'package:social_app/domain/entity/comment.dart';
import 'package:social_app/domain/entity/page_data.dart';

abstract class CommentRepository {
  Future<Either<Comment, String>> createComment(String content, String postId);
  Future<Either<void, String>> deleteComment(String id);
  Future<Either<Comment, String>> updateComment(String id, String content);
  Future<Either<PageData<Comment>, String>> getPostComments(
    String postId, {
    required int page,
    required int limit,
  });
}
