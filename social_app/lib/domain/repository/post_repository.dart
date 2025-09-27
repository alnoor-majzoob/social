import 'package:fpdart/fpdart.dart';
import 'package:social_app/domain/entity/page_data.dart';
import 'package:social_app/domain/entity/post.dart';

abstract class PostRepository {
  Future<Either<Post, String>> createPost(String caption, String imagePath);
  Future<Either<void, String>> deletePost(String id);
  Future<Either<Post, String>> updatedPost(String id,
      {String? caption, String? imagePath});
  Future<Either<PageData<Post>, String>> getUserPosts(
    String id, {
    required int page,
    required int limit,
  });
  Future<Either<PageData<Post>, String>> getTimelinePosts({
    required int page,
    required int limit,
  });
  Future<Either<Post, void>> toggleLike(
    String postId,
  );
}
