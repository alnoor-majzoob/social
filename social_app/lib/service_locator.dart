import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:social_app/core/util/auth_interceptor.dart';
import 'package:social_app/data/datasource/local/auth_local_datasource.dart';
import 'package:social_app/data/datasource/remote/remote_auth_datasource.dart';
import 'package:social_app/data/datasource/remote/remote_comment_datasource.dart';
import 'package:social_app/data/datasource/remote/remote_post_datasource.dart';
import 'package:social_app/data/datasource/remote/remote_profile_datasource.dart';
import 'package:social_app/data/repository/auth_repository_impl.dart';
import 'package:social_app/data/repository/comment_repository_impl.dart';
import 'package:social_app/data/repository/post_repository_impl.dart';
import 'package:social_app/data/repository/profile_repository_impl.dart';
import 'package:social_app/domain/repository/auth_repository.dart';
import 'package:social_app/domain/repository/comment_repository.dart';
import 'package:social_app/domain/repository/post_repository.dart';
import 'package:social_app/domain/repository/profile_repository.dart';
import 'package:social_app/presentation/page/auth/cubit/auth_cubit.dart';
import 'package:social_app/presentation/page/profile/cubit/profile_cubit.dart';

final serviceLocator = GetIt.instance;

Future<void> initDependencies() async {
  await _setupSharedprefrance();
  await _setupDio();
  await _setupDatasources();
  await _setupRepositories();
  await _setupBlocs();
}

Future<void> _setupSharedprefrance() async {
  final instance = await SharedPreferences.getInstance();
  serviceLocator.registerLazySingleton(() => instance);
}

Future<void> _setupDio() async {
  final authLocalSource = AuthLocalDatasourceImpl(serviceLocator());

  serviceLocator
      .registerLazySingleton<AuthLocalDatasource>(() => authLocalSource);

  final dio = Dio(
    BaseOptions(
      responseType: ResponseType.json,
      validateStatus: (_) => true,
    ),
  );
  dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
  dio.interceptors.add(AuthInterceptor(authLocalSource));
  serviceLocator.registerLazySingleton(() => dio);
}

Future<void> _setupDatasources() async {
  serviceLocator.registerLazySingleton<AuthRemoteDatasource>(
      () => AuthRemoteDatasourceImpl(serviceLocator()));
  serviceLocator.registerLazySingleton<ProfileRemoteDatasource>(
      () => ProfileRemoteDatasourceImpl(serviceLocator()));
  serviceLocator.registerLazySingleton<RemotePostDatasource>(
      () => RemotePostDatasourceImpl(serviceLocator()));
  serviceLocator.registerLazySingleton<RemoteCommentDatasource>(
      () => RemoteCommentDatasourceImpl(serviceLocator()));
}

Future<void> _setupRepositories() async {
  serviceLocator.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      authLocalDatasource: serviceLocator(),
      authRemoteDatasource: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      profileRemoteDatasource: serviceLocator(),
      authLocalDatasource: serviceLocator(),
    ),
  );

  serviceLocator.registerLazySingleton<PostRepository>(
    () => PostRepositoryImpl(
      remotePostDatasource: serviceLocator(),
      authLocalDatasource: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton<CommentRepository>(
    () => CommentRepositoryImpl(
      remoteCommentDatasource: serviceLocator(),
      authLocalDatasource: serviceLocator(),
    ),
  );
}

Future<void> _setupBlocs() async {
  serviceLocator.registerLazySingleton(() => AuthCubit(serviceLocator()));
  serviceLocator.registerSingleton(() => ProfileCubit(serviceLocator()));
  // serviceLocator.registerLazySingleton(() => TimelineCubit(serviceLocator()));
}
