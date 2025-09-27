import 'package:fpdart/fpdart.dart';
import 'package:social_app/core/entity/app_user.dart';

abstract interface class AuthRepository {
  Future<Either<AppUser, String>> login({
    required String email,
    required String password,
  });

  Future<Either<AppUser, String>> signup({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required DateTime birthday,
  });

  Future<Either<AppUser, void>> getCurrentUser();

  Future<void> logout();

  Stream<AppUser?> watchUserChanges();
}
