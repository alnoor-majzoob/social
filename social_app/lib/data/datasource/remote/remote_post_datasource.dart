import 'package:dio/dio.dart';
import 'package:social_app/core/constants/api_constant.dart';
import 'package:social_app/data/model/api_page_response_model.dart';
import 'package:social_app/data/model/api_response_model.dart';

abstract interface class RemotePostDatasource {
  Future<ApiResponseModel> createPost(
    String caption,
    String imagePath, {
    required String token,
  });

  Future<ApiResponseModel> deletePost(
    String id, {
    required String token,
  });

  Future<ApiResponseModel> updatePost(
    String id, {
    String? caption,
    String? imagePath,
    required String token,
  });

  Future<ApiPageResponseModel> getUserPosts(
    String id, {
    required String token,
    required int page,
    required int limit,
  });

  Future<ApiPageResponseModel> getTimelinePosts({
    required String token,
    required int page,
    required int limit,
  });

  Future<ApiResponseModel> toggleLike(String postId, String token);

  Future<ApiPageResponseModel> getLikedUser(
    String postId,
    String token, {
    required int page,
    required int limit,
  });
}

class RemotePostDatasourceImpl implements RemotePostDatasource {
  final Dio client;

  RemotePostDatasourceImpl(this.client);

  @override
  Future<ApiResponseModel> createPost(String caption, String imagePath,
      {required String token}) async {
    final body = FormData.fromMap({
      'caption': caption,
      'post_image': await MultipartFile.fromFile(imagePath,
          contentType: DioMediaType.parse('image/*')),
    });

    final response = await client.post(
      ApiConstant.postResource,
      options: ApiConstant.tokenOption(token),
      data: body,
    );

    return ApiResponseModel.fromMap(
      response.data,
      response.statusCode ?? 400,
    );
  }

  @override
  Future<ApiResponseModel> deletePost(String id,
      {required String token}) async {
    final response = await client.delete(
      '${ApiConstant.postResource}$id',
      options: ApiConstant.tokenOption(token),
    );

    return ApiResponseModel.fromMap(
      response.data,
      response.statusCode ?? 400,
    );
  }

  @override
  Future<ApiPageResponseModel> getTimelinePosts(
      {required String token, required int page, required int limit}) async {
    final response = await client.get(
      '${ApiConstant.postResource}/timeline',
      options: ApiConstant.tokenOption(token),
      queryParameters: {
        'page': page,
        'limit': limit,
      },
    );

    return ApiPageResponseModel.fromMap(
      response.data,
      response.statusCode ?? 400,
    );
  }

  @override
  Future<ApiPageResponseModel> getUserPosts(String id,
      {required String token, required int page, required int limit}) async {
    final response = await client.get(
      '${ApiConstant.postResource}user/$id',
      options: ApiConstant.tokenOption(token),
      queryParameters: {
        'page': page,
        'limit': limit,
      },
    );

    return ApiPageResponseModel.fromMap(
      response.data,
      response.statusCode ?? 400,
    );
  }

  @override
  Future<ApiResponseModel> updatePost(String id,
      {String? caption, String? imagePath, required String token}) async {
    if (caption == null && imagePath == null) {
      throw Exception('at least one of (caption, imagePath) must provided.');
    }

    final body = FormData();

    if (caption != null) {
      body.fields.add(MapEntry('caption', caption));
    }

    if (imagePath != null) {
      body.files
          .add(MapEntry('post_image', await MultipartFile.fromFile(imagePath)));
    }

    final response = await client.put(
      '${ApiConstant.postResource}$id',
      options: ApiConstant.tokenOption(token),
      data: body,
    );

    return ApiResponseModel.fromMap(
      response.data,
      response.statusCode ?? 400,
    );
  }

  @override
  Future<ApiPageResponseModel> getLikedUser(String postId, String token,
      {required int page, required int limit}) async {
    final response = await client.get(
      '${ApiConstant.postResource}$postId/likes',
      options: ApiConstant.tokenOption(token),
      queryParameters: {
        'page': page,
        'limit': limit,
      },
    );

    return ApiPageResponseModel.fromMap(
      response.data,
      response.statusCode ?? 400,
    );
  }

  @override
  Future<ApiResponseModel> toggleLike(String postId, String token) async {
    final response = await client.put(
      '${ApiConstant.postResource}$postId/toggle-like',
      options: ApiConstant.tokenOption(token),
    );

    return ApiResponseModel.fromMap(
      response.data,
      response.statusCode ?? 400,
    );
  }
}
