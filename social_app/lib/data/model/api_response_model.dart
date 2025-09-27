class ApiResponseModel {
  final bool success;
  final String message;
  final Map<String, dynamic>? data;
  final int statusCode;

  ApiResponseModel({
    required this.success,
    required this.message,
    this.data,
    required this.statusCode,
  });

  factory ApiResponseModel.fromMap(Map<String, dynamic> map, int code) {
    return ApiResponseModel(
      success: map['success'] ?? false,
      message: map['message'] ?? '',
      data: map['data'],
      statusCode: code,
    );
  }
}
