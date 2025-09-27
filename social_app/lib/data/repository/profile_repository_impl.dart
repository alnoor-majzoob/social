import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:social_app/data/datasource/local/auth_local_datasource.dart';
import 'package:social_app/data/datasource/remote/remote_profile_datasource.dart';
import 'package:social_app/data/model/profile_model.dart';
import 'package:social_app/domain/entity/page_data.dart';
import 'package:social_app/domain/entity/profile.dart';
import 'package:social_app/domain/repository/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDatasource profileRemoteDatasource;
  final AuthLocalDatasource authLocalDatasource;

  ProfileRepositoryImpl({
    required this.profileRemoteDatasource,
    required this.authLocalDatasource,
  });

  @override
  Future<Either<Profile, String>> fetchProfile(String profileId) async {
    try {
      final token = await authLocalDatasource.getAccessToken();
      final apiResponse =
          await profileRemoteDatasource.fetchProfile(profileId, token!);

      if (apiResponse.success) {
        final profile = ProfileModel.fromMap(apiResponse.data!);

        return Either.left(profile);
      } else {
        return Either.right(apiResponse.message);
      }
    } catch (e) {
      return Either.right(
          e is DioException ? 'Connection error' : e.toString());
    }
  }

  @override
  Future<Either<void, String>> toggleFollowState(String targetProfileId) async {
    try {
      final token = await authLocalDatasource.getAccessToken();
      final apiResponse = await profileRemoteDatasource.toggleFollowState(
          targetProfileId, token!);

      if (apiResponse.success) {
        return Either.left(null);
      } else {
        return Either.right(apiResponse.message);
      }
    } catch (e) {
      return Either.right(
          e is DioException ? 'Connection error' : e.toString());
    }
  }

  @override
  Future<Either<PageData<Profile>, String>> searchProfile(String q,
      {required int page, required int limit}) async {
    try {
      final token = await authLocalDatasource.getAccessToken();
      final apiPageResponse = await profileRemoteDatasource
          .searchProfile(q, token!, page: page, limit: limit);

      if (apiPageResponse.success) {
        return Either.left(
          apiPageResponse.cast(
            (e) => ProfileModel.fromMap(e),
          ),
        );
      } else {
        return Either.right(apiPageResponse.message);
      }
    } catch (e) {
      return Either.right(
          e is DioException ? 'Connection error' : e.toString());
    }
  }

  @override
  Future<Either<Profile, void>> updateProfile(
      {String? bio, String? imagePath}) async {
    try {
      final token = await authLocalDatasource.getAccessToken();
      final apiResponse =
          await profileRemoteDatasource.updateProfile(token!, bio, imagePath);

      if (apiResponse.success) {
        return Either.left(
          ProfileModel.fromMap(apiResponse.data!),
        );
      } else {
        return Either.right(null);
      }
    } catch (e) {
      return Either.right(null);
    }
  }

  @override
  Future<Either<PageData<Profile>, String>> viewProfileFollowers(
    String id, {
    required int page,
    required int limit,
  }) async {
    try {
      final token = await authLocalDatasource.getAccessToken();
      final apiPageResponse = await profileRemoteDatasource
          .getUserFollowers(id, token!, page: page, limit: limit);

      if (apiPageResponse.success) {
        return Either.left(
          apiPageResponse.cast(
            (e) => ProfileModel.fromMap(e),
          ),
        );
      } else {
        return Either.right(apiPageResponse.message);
      }
    } catch (e) {
      return Either.right(
          e is DioException ? 'Connection error' : e.toString());
    }
  }

  @override
  Future<Either<PageData<Profile>, String>> viewProfileFollowings(
    String id, {
    required int page,
    required int limit,
  }) async {
    try {
      final token = await authLocalDatasource.getAccessToken();
      final apiPageResponse = await profileRemoteDatasource
          .getUserFollowing(id, token!, page: page, limit: limit);

      if (apiPageResponse.success) {
        return Either.left(
          apiPageResponse.cast(
            (e) => ProfileModel.fromMap(e),
          ),
        );
      } else {
        return Either.right(apiPageResponse.message);
      }
    } catch (e) {
      return Either.right(
          e is DioException ? 'Connection error' : e.toString());
    }
  }
}
