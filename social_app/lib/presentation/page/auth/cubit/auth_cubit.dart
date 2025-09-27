import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_app/core/entity/app_user.dart';
import 'package:social_app/domain/repository/auth_repository.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository authRepository;

  AppUser? _user;

  AuthCubit(this.authRepository) : super(AuthInitialState()) {
    authRepository.watchUserChanges().listen(
      (user) {
        if (user == null) {
          emit(AuthLoggedOutState());
        } else {
          if (state is! AuthLoggedInState) {
            emit(AuthLoggedInState(user));
          }
        }
      },
    );
  }

  void checkAuthStatus() async {
    emit(AuthLoadingState());

    final result = await authRepository.getCurrentUser();
    result.fold(
      (user) {
        _user = user;
        emit(AuthLoggedInState(user));
      },
      (_) {
        emit(AuthLoggedOutState());
      },
    );
  }

  AppUser? get currentUser => _user;

  void login({
    required String email,
    required String password,
  }) async {
    emit(AuthLoadingState());

    final result = await authRepository.login(email: email, password: password);

    result.fold(
      (user) {
        _user = user;
        emit(AuthLoggedInState(user));
      },
      (error) {
        emit(AuthErrorState(error));
        emit(AuthInitialState());
      },
    );
  }

  void signup(
      {required String email,
      required String password,
      required String firstName,
      required String lastName,
      required DateTime birthday}) async {
    emit(AuthLoadingState());

    final result = await authRepository.signup(
      email: email,
      password: password,
      firstName: firstName,
      lastName: lastName,
      birthday: birthday,
    );

    result.fold(
      (user) {
        _user = user;
        emit(AuthLoggedInState(user));
      },
      (error) {
        emit(AuthErrorState(error));
        emit(AuthInitialState());
      },
    );
  }

  void logout() async {
    await authRepository.logout();
    _user = null;
    emit(AuthLoggedOutState());
  }
}
