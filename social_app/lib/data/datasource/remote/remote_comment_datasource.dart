import 'package:dio/dio.dart';
import 'package:social_app/core/constants/api_constant.dart';
import 'package:social_app/data/model/api_page_response_model.dart';
import 'package:social_app/data/model/api_response_model.dart';

abstract interface class RemoteCommentDatasource {
  Future<ApiResponseModel> createComment(
    String content, {
    required String postId,
    required String token,
  });

  Future<ApiResponseModel> deleteComment(
    String id, {
    required String token,
  });

  Future<ApiResponseModel> updateComment(
    String id,
    String content, {
    required String token,
  });

  Future<ApiPageResponseModel> getPostcomments(
    String postId, {
    required String token,
    required int page,
    required int limit,
  });
}

class RemoteCommentDatasourceImpl implements RemoteCommentDatasource {
  final Dio client;

  RemoteCommentDatasourceImpl(this.client);

  @override
  Future<ApiResponseModel> createComment(String content,
      {required String postId, required String token}) async {
    final response = await client.post(
      ApiConstant.commentResource,
      options: ApiConstant.tokenOption(token),
      data: {
        'content': content,
        'post_id': postId,
      },
    );

    return ApiResponseModel.fromMap(
      response.data,
      response.statusCode ?? 400,
    );
  }

  @override
  Future<ApiResponseModel> deleteComment(String id,
      {required String token}) async {
    final response = await client.delete(
      '${ApiConstant.commentResource}/$id',
      options: ApiConstant.tokenOption(token),
    );

    return ApiResponseModel.fromMap(
      response.data,
      response.statusCode ?? 400,
    );
  }

  @override
  Future<ApiPageResponseModel> getPostcomments(String postId,
      {required String token, required int page, required int limit}) async {
    final response = await client.get(
      '${ApiConstant.commentResource}/post/$postId',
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
  Future<ApiResponseModel> updateComment(String id, String content,
      {required String token}) async {
    final response = await client.put(
      '${ApiConstant.commentResource}/$id',
      options: ApiConstant.tokenOption(token),
    );

    return ApiResponseModel.fromMap(
      response.data,
      response.statusCode ?? 400,
    );
  }
}
