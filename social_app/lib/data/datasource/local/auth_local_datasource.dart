import 'dart:convert';

import 'package:social_app/data/model/app_user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class AuthLocalDatasource {
  Future<void> saveUser(AppUserModel? user);
  Future<AppUserModel?> getUser();
  Future<String?> getAccessToken();
}

const _userKey = 'USER_PREF_KEY';

class AuthLocalDatasourceImpl implements AuthLocalDatasource {
  final SharedPreferences prefs;

  AuthLocalDatasourceImpl(this.prefs);

  @override
  Future<AppUserModel?> getUser() async {
    final str = prefs.getString(_userKey);

    if (str == null || str.trim().isEmpty) {
      return null;
    }

    final userMap = jsonDecode(str);

    return AppUserModel.fromMap(userMap);
  }

  @override
  Future<void> saveUser(AppUserModel? user) async {
    if (user == null) {
      await prefs.setString(_userKey, '');
      return;
    }

    final userMap = user.toMap();
    final str = jsonEncode(userMap);

    await prefs.setString(_userKey, str);
  }

  @override
  Future<String?> getAccessToken() async => (await getUser())?.accessToken;
}
