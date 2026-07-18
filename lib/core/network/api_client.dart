import 'package:dio/dio.dart';

import 'api_exception.dart';

/// Thin Dio wrapper that maps low-level errors to [ApiException].
class ApiClient {
  final Dio _dio;

  ApiClient([Dio? dio])
      : _dio = dio ??
            Dio(
              BaseOptions(
                connectTimeout: const Duration(seconds: 12),
                receiveTimeout: const Duration(seconds: 12),
                responseType: ResponseType.json,
              ),
            );

  Future<Map<String, dynamic>> getJson(String url) async {
    try {
      final res = await _dio.get<dynamic>(url);
      final data = res.data;
      if (data is Map<String, dynamic>) return data;
      if (data is Map) return Map<String, dynamic>.from(data);
      throw const ApiException(ApiErrorType.parse, 'Unexpected response shape');
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException(ApiErrorType.unknown, e.toString());
    }
  }
}
