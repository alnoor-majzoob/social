import 'package:fpdart/fpdart.dart';
import 'package:social_app/domain/entity/page_data.dart';
import 'package:social_app/domain/entity/profile.dart';

abstract interface class ProfileRepository {
  Future<Either<Profile, String>> fetchProfile(String profileId);

  Future<Either<void, String>> toggleFollowState(String targetProfileId);

  Future<Either<PageData<Profile>, String>> searchProfile(String q,
      {required int page, required int limit});

  Future<Either<Profile, void>> updateProfile({
    String? bio,
    String? imagePath,
  });

  Future<Either<PageData<Profile>, String>> viewProfileFollowers(
    String id, {
    required int page,
    required int limit,
  });

  Future<Either<PageData<Profile>, String>> viewProfileFollowings(
    String id, {
    required int page,
    required int limit,
  });
}
