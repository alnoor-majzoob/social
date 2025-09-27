part of 'auth_cubit.dart';

abstract interface class AuthState {}

final class AuthInitialState extends AuthState {}

final class AuthLoggedInState extends AuthState {
  final AppUser user;

  AuthLoggedInState(this.user);
}

final class AuthLoggedOutState extends AuthState {}

final class AuthLoadingState extends AuthState {}

final class AuthErrorState extends AuthState {
  final String error;

  AuthErrorState(this.error);
}
