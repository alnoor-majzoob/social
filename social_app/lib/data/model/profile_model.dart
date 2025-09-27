import 'package:social_app/domain/entity/profile.dart';

class ProfileModel extends Profile {
  ProfileModel({
    required super.firstName,
    required super.lastName,
    super.image,
    required super.birthday,
    required super.bio,
    required super.postCounts,
    required super.followers,
    required super.following,
    required super.isFollowedByMe,
    required super.id,
  });

  factory ProfileModel.fromMap(Map<String, dynamic> map) {
    return ProfileModel(
      id: map['id'],
      firstName: map['first_name'],
      lastName: map['last_name'],
      image: map['profile_image'],
      bio: map['bio'],
      birthday: DateTime.fromMillisecondsSinceEpoch(map['birthday']),
      postCounts: map['posts_count'],
      followers: map['followers'],
      following: map['following'],
      isFollowedByMe: map['is_followed'],
    );
  }
}
