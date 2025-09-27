import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:social_app/data/datasource/local/auth_local_datasource.dart';
import 'package:social_app/data/datasource/remote/remote_post_datasource.dart';
import 'package:social_app/data/model/post_model.dart';
import 'package:social_app/domain/entity/page_data.dart';
import 'package:social_app/domain/entity/post.dart';
import 'package:social_app/domain/repository/post_repository.dart';

class PostRepositoryImpl implements PostRepository {
  final RemotePostDatasource remotePostDatasource;
  final AuthLocalDatasource authLocalDatasource;

  PostRepositoryImpl({
    required this.remotePostDatasource,
    required this.authLocalDatasource,
  });

  @override
  Future<Either<Post, String>> createPost(
      String caption, String imagePath) async {
    try {
      final token = await authLocalDatasource.getAccessToken();
      final response = await remotePostDatasource.createPost(caption, imagePath,
          token: token!);

      if (response.success) {
        return left(PostModel.fromMap(response.data!));
      } else {
        return right(response.message);
      }
    } catch (e) {
      return right(
          e is DioException ? 'Connection error' : 'Something went wrong');
    }
  }

  @override
  Future<Either<void, String>> deletePost(String id) async {
    try {
      final token = await authLocalDatasource.getAccessToken();
      final response = await remotePostDatasource.deletePost(id, token: token!);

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
  Future<Either<PageData<Post>, String>> getTimelinePosts(
      {required int page, required int limit}) async {
    try {
      final token = await authLocalDatasource.getAccessToken();
      final response = await remotePostDatasource.getTimelinePosts(
          token: token!, page: page, limit: limit);

      if (response.success) {
        return left(response.cast((e) => PostModel.fromMap(e)));
      } else {
        return right(response.message);
      }
    } catch (e) {
      print(e);
      return right(
          e is DioException ? 'Connection error' : 'Something went wrong');
    }
  }

  @override
  Future<Either<PageData<Post>, String>> getUserPosts(String id,
      {required int page, required int limit}) async {
    try {
      final token = await authLocalDatasource.getAccessToken();
      final response = await remotePostDatasource.getUserPosts(id,
          token: token!, page: page, limit: limit);

      if (response.success) {
        return left(response.cast((e) => PostModel.fromMap(e)));
      } else {
        return right(response.message);
      }
    } catch (e) {
      return right(
          e is DioException ? 'Connection error' : 'Something went wrong');
    }
  }

  @override
  Future<Either<Post, String>> updatedPost(String id,
      {String? caption, String? imagePath}) async {
    try {
      final token = await authLocalDatasource.getAccessToken();
      final response = await remotePostDatasource.updatePost(id,
          caption: caption, imagePath: imagePath, token: token!);

      if (response.success) {
        return left(PostModel.fromMap(response.data!));
      } else {
        return right(response.message);
      }
    } catch (e) {
      return right(
          e is DioException ? 'Connection error' : 'Something went wrong');
    }
  }

  @override
  Future<Either<Post, void>> toggleLike(String postId) async {
    try {
      final token = await authLocalDatasource.getAccessToken();
      final response = await remotePostDatasource.toggleLike(postId, token!);

      if (response.success) {
        return left(PostModel.fromMap(response.data!));
      } else {
        return right(null);
      }
    } catch (e) {
      return right(null);
    }
  }
}
