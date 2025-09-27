import 'package:social_app/core/entity/app_user.dart';

class AppUserModel extends AppUser {
  AppUserModel({
    required super.id,
    required super.accessToken,
  });

  factory AppUserModel.fromMap(Map<String, dynamic> map) {
    final user = map['user'];

    if (user != null) {
      return AppUserModel(
        id: user['id'],
        accessToken: map['access_token'],
      );
    } else {
      return AppUserModel(
        id: map['id'],
        accessToken: map['access_token'],
      );
    }
  }

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    result.addAll({'id': id});
    result.addAll({'access_token': accessToken});

    return result;
  }
}
