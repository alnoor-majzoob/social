import 'package:social_app/core/constants/api_constant.dart';
import 'package:social_app/data/model/api_response_model.dart';
import 'package:dio/dio.dart';

abstract interface class AuthRemoteDatasource {
  Future<ApiResponseModel> login({
    required String email,
    required String password,
  });
  Future<ApiResponseModel> signup({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required DateTime birthday,
  });
}

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  final Dio client;

  AuthRemoteDatasourceImpl(this.client);

  @override
  Future<ApiResponseModel> login(
      {required String email, required String password}) async {
    final response = await client.post(
      '${ApiConstant.authResource}login',
      data: {
        'email': email,
        'password': password,
      },
      options: Options(
        validateStatus: (_) => true,
      ),
    );

    return ApiResponseModel.fromMap(response.data, response.statusCode ?? 404);
  }

  @override
  Future<ApiResponseModel> signup(
      {required String email,
      required String password,
      required String firstName,
      required String lastName,
      required DateTime birthday}) async {
    final response = await client.post(
      '${ApiConstant.authResource}signup',
      data: {
        'email': email,
        'password': password,
        'first_name': firstName,
        'last_name': lastName,
        'birthday': birthday.millisecondsSinceEpoch,
      },
      options: Options(
        validateStatus: (_) => true,
      ),
    );

    return ApiResponseModel.fromMap(response.data, response.statusCode ?? 404);
  }
}
