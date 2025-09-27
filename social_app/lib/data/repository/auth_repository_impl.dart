import 'dart:async';

import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:social_app/core/entity/app_user.dart';
import 'package:social_app/data/datasource/local/auth_local_datasource.dart';
import 'package:social_app/data/datasource/remote/remote_auth_datasource.dart';
import 'package:social_app/data/model/app_user_model.dart';
import 'package:social_app/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDatasource authLocalDatasource;
  final AuthRemoteDatasource authRemoteDatasource;
  final StreamController<AppUser?> controller = StreamController.broadcast();

  AuthRepositoryImpl({
    required this.authLocalDatasource,
    required this.authRemoteDatasource,
  });

  @override
  Future<Either<AppUser, String>> login(
      {required String email, required String password}) async {
    try {
      final apiResponse =
          await authRemoteDatasource.login(email: email, password: password);

      if (apiResponse.success) {
        final user =
            AppUserModel.fromMap(apiResponse.data! as Map<String, dynamic>);
        await authLocalDatasource.saveUser(user);
        return Either.left(user);
      } else {
        return Either.right(apiResponse.message);
      }
    } catch (e) {
      return Either.right(
          e is DioException ? 'Connection error' : e.toString());
    }
  }

  @override
  Future<Either<AppUser, String>> signup(
      {required String email,
      required String password,
      required String firstName,
      required String lastName,
      required DateTime birthday}) async {
    try {
      final apiResponse = await authRemoteDatasource.signup(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
        birthday: birthday,
      );

      if (apiResponse.success) {
        final user =
            AppUserModel.fromMap(apiResponse.data! as Map<String, dynamic>);
        await authLocalDatasource.saveUser(user);
        return Either.left(user);
      } else {
        return Either.right(apiResponse.message);
      }
    } catch (e) {
      return Either.right('Connection error');
    }
  }

  @override
  Future<Either<AppUser, void>> getCurrentUser() async {
    final user = await authLocalDatasource.getUser();

    if (user != null) {
      return Either.left(user);
    } else {
      return Either.right(null);
    }
  }

  @override
  Future<void> logout() async {
    await authLocalDatasource.saveUser(null);
    controller.add(null);
  }

  @override
  Stream<AppUser?> watchUserChanges() => controller.stream;
}
