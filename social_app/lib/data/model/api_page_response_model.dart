import 'package:social_app/domain/entity/page_data.dart';

class ApiPageResponseModel extends PageData {
  final bool success;
  final String message;
  final Map? data;
  final int statusCode;

  ApiPageResponseModel({
    required this.success,
    required this.message,
    this.data,
    required this.statusCode,
    required super.currentPage,
    required super.limit,
    super.prevPage,
    super.nextPage,
    required super.allPages,
    required super.items,
  });

  PageData<T> cast<T>(T Function(dynamic e) itemsMapper) => PageData<T>(
        currentPage: currentPage,
        prevPage: prevPage,
        nextPage: nextPage,
        allPages: allPages,
        limit: limit,
        items: items.map(itemsMapper).toList(),
      );

  factory ApiPageResponseModel.fromMap(Map<String, dynamic> map, int code) {
    return ApiPageResponseModel(
      success: map['success'],
      message: map['message'],
      data: map['data'],
      statusCode: code,
      currentPage: map['data']['page'],
      limit: map['data']['limit'],
      prevPage: map['data']['prev_page'],
      nextPage: map['data']['next_page'],
      allPages: map['data']['all_pages'],
      items: map['data']['data'],
    );
  }
}
