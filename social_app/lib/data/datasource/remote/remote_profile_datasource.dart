import 'package:dio/dio.dart';
import 'package:social_app/core/constants/api_constant.dart';
import 'package:social_app/data/model/api_page_response_model.dart';
import 'package:social_app/data/model/api_response_model.dart';

abstract interface class ProfileRemoteDatasource {
  Future<ApiResponseModel> fetchProfile(String id, String token);
  Future<ApiResponseModel> toggleFollowState(
      String targetProfileId, String token);
  Future<ApiPageResponseModel> searchProfile(String q, String token,
      {required int page, required int limit});

  Future<ApiResponseModel> updateProfile(
      String token, String? bio, String? imagePath);

  Future<ApiPageResponseModel> getUserFollowers(
    String id,
    String token, {
    required int page,
    required int limit,
  });

  Future<ApiPageResponseModel> getUserFollowing(
    String id,
    String token, {
    required int page,
    required int limit,
  });
}

class ProfileRemoteDatasourceImpl implements ProfileRemoteDatasource {
  final Dio client;

  ProfileRemoteDatasourceImpl(this.client);

  @override
  Future<ApiResponseModel> fetchProfile(String id, String token) async {
    final response = await client.get(
      '${ApiConstant.profileResource}$id',
      options: ApiConstant.tokenOption(token),
    );

    return ApiResponseModel.fromMap(response.data, response.statusCode ?? 404);
  }

  @override
  Future<ApiResponseModel> toggleFollowState(
      String targetProfileId, String token) async {
    final response = await client.put(
      '${ApiConstant.profileResource}$targetProfileId/toggle-follow',
      options: ApiConstant.tokenOption(token),
    );

    return ApiResponseModel.fromMap(response.data, response.statusCode ?? 404);
  }

  @override
  Future<ApiPageResponseModel> searchProfile(String q, String token,
      {required int page, required int limit}) async {
    final response = await client.get(
      '${ApiConstant.profileResource}search',
      options: ApiConstant.tokenOption(token).copyWith(),
      queryParameters: {
        'q': q,
        'page': page,
        'limit': limit,
      },
    );

    return ApiPageResponseModel.fromMap(
        response.data, response.statusCode ?? 404);
  }

  @override
  Future<ApiResponseModel> updateProfile(
      String token, String? bio, String? imagePath) async {
    if (bio == null && imagePath == null) {
      throw Exception('There is no need to update profile');
    }

    final body = FormData();

    if (bio != null) {
      body.fields.add(MapEntry('bio', bio));
    }

    if (imagePath != null) {
      body.files.add(
        MapEntry(
          'profile_image',
          await MultipartFile.fromFile(
            imagePath,
            contentType: DioMediaType.parse('image/*'),
          ),
        ),
      );
    }

    final response = await client.put(
      ApiConstant.profileResource,
      options: ApiConstant.tokenOption(token),
      data: body,
    );

    return ApiResponseModel.fromMap(response.data, response.statusCode ?? 404);
  }

  @override
  Future<ApiPageResponseModel> getUserFollowers(
    String id,
    String token, {
    required int page,
    required int limit,
  }) async {
    final response = await client.get(
      '${ApiConstant.profileResource}$id/followers',
      options: ApiConstant.tokenOption(token).copyWith(),
      queryParameters: {
        'page': page,
        'limit': limit,
      },
    );

    return ApiPageResponseModel.fromMap(
        response.data, response.statusCode ?? 404);
  }

  @override
  Future<ApiPageResponseModel> getUserFollowing(
    String id,
    String token, {
    required int page,
    required int limit,
  }) async {
    final response = await client.get(
      '${ApiConstant.profileResource}$id/following',
      options: ApiConstant.tokenOption(token).copyWith(),
      queryParameters: {
        'page': page,
        'limit': limit,
      },
    );

    return ApiPageResponseModel.fromMap(
        response.data, response.statusCode ?? 404);
  }
}
