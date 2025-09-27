import 'package:dio/dio.dart';

class ApiConstant {
  ApiConstant._();

  static String baseUrl = 'http://localhost:8000/api/';

  static String authResource = '${baseUrl}auth/';

  static String profileResource = '${baseUrl}profile/';

  static String postResource = '${baseUrl}post/';

  static String commentResource = '${baseUrl}comment/';

  static Options tokenOption(String token,
          [String headerName = 'Authorization', String prefix = 'Berear']) =>
      Options(
        headers: {
          headerName: '$prefix $token',
        },
        validateStatus: (_) => true,
      );
}
