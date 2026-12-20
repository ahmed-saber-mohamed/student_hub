import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/announcement.dart';

final dioProvider = Provider<Dio>((ref) {
  return Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
});

class ApiService {
  ApiService(this._dio);

  final Dio _dio;

  Future<List<Announcement>> fetchAnnouncements() async {
    try {
      return await _fetchFrom('https://dummyjson.com/posts');
    } on DioException catch (first) {
      try {
        return await _fetchFrom('https://jsonplaceholder.typicode.com/posts');
      } on DioException {
        throw Exception(_errorText(first));
      }
    }
  }

  Future<List<Announcement>> _fetchFrom(String url) async {
    final response = await _dio.get<dynamic>(
      url,
      queryParameters: {'limit': 5},
    );

    final raw = response.data;
    final List<dynamic> items = raw is List
        ? raw
        : ((raw as Map<String, dynamic>)['posts'] as List<dynamic>);

    return items
        .map((item) => Announcement.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  String _errorText(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return 'Connection timed out, please try again';
    } else if (e.type == DioExceptionType.connectionError) {
      return 'No internet connection';
    } else if (e.type == DioExceptionType.badResponse) {
      return 'Server error, please try again later';
    }
    return 'Something went wrong';
  }
}

final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService(ref.watch(dioProvider));
});