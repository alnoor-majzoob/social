import 'package:social_app/core/entity/app_user.dart';

class Profile extends AppUser {
  final String firstName;
  final String lastName;
  final String? image;
  String? bio;
  final DateTime birthday;
  final int postCounts;
  final int followers;
  final int following;
  final bool isFollowedByMe;

  Profile({
    required this.firstName,
    required this.lastName,
    this.image,
    required this.birthday,
    required this.postCounts,
    this.bio,
    required this.followers,
    required this.following,
    required this.isFollowedByMe,
    required super.id,
  }) : super(accessToken: '');

  String get fullName => '$firstName $lastName';

  Profile copyWith({
    String? firstName,
    String? lastName,
    String? image,
    String? bio,
    DateTime? birthday,
    int? postCounts,
    int? followers,
    int? following,
    bool? isFollowedByMe,
  }) {
    return Profile(
      id: id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      image: image ?? this.image,
      bio: bio ?? this.bio,
      birthday: birthday ?? this.birthday,
      postCounts: postCounts ?? this.postCounts,
      followers: followers ?? this.followers,
      following: following ?? this.following,
      isFollowedByMe: isFollowedByMe ?? this.isFollowedByMe,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Profile &&
        other.firstName == firstName &&
        other.lastName == lastName &&
        other.image == image &&
        other.bio == bio &&
        other.birthday == birthday &&
        other.postCounts == postCounts &&
        other.followers == followers &&
        other.following == following &&
        other.isFollowedByMe == isFollowedByMe;
  }

  @override
  int get hashCode {
    return firstName.hashCode ^
        lastName.hashCode ^
        image.hashCode ^
        bio.hashCode ^
        birthday.hashCode ^
        postCounts.hashCode ^
        followers.hashCode ^
        following.hashCode ^
        isFollowedByMe.hashCode;
  }
}
