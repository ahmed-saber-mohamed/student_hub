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
      final response = await _dio.get<List<dynamic>>(
        'https://jsonplaceholder.typicode.com/posts',
        queryParameters: {'_limit': 5},
      );

      final data = response.data ?? [];
      return data
          .map((item) => Announcement.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw Exception('Connection timed out, please try again');
      } else if (e.type == DioExceptionType.connectionError) {
        throw Exception('No internet connection');
      } else if (e.type == DioExceptionType.badResponse) {
        throw Exception('Server error, please try again later');
      }
      throw Exception('Something went wrong');
    }
  }
}

final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService(ref.watch(dioProvider));
});