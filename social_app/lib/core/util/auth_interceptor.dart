import 'package:dio/dio.dart';
import 'package:social_app/data/datasource/local/auth_local_datasource.dart';

class AuthInterceptor extends Interceptor {
  final AuthLocalDatasource authLocalDatasource;

  AuthInterceptor(this.authLocalDatasource);

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (response.statusCode == 401) {
      authLocalDatasource.saveUser(null);
    }
    super.onResponse(response, handler);
  }
}
