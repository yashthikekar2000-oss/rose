import 'package:dio/dio.dart';

/// Typed, user-friendly network error.
enum ApiErrorType { noInternet, timeout, server, parse, unknown }

class ApiException implements Exception {
  final ApiErrorType type;
  final String message;

  const ApiException(this.type, this.message);

  /// Short, friendly message shown in the Error state.
  String get friendlyMessage {
    switch (type) {
      case ApiErrorType.noInternet:
        return "You're offline. Check your connection and try again.";
      case ApiErrorType.timeout:
        return 'The request took too long. Please try again.';
      case ApiErrorType.server:
        return 'Our servers are having a moment. Please retry.';
      case ApiErrorType.parse:
        return "We couldn't read the profiles. Please retry.";
      case ApiErrorType.unknown:
        return 'Something went wrong. Please try again.';
    }
  }

  factory ApiException.fromDio(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiException(ApiErrorType.timeout, 'Request timed out');
      case DioExceptionType.connectionError:
        return const ApiException(ApiErrorType.noInternet, 'No internet');
      case DioExceptionType.badResponse:
        final code = e.response?.statusCode ?? 0;
        return ApiException(ApiErrorType.server, 'Server error ($code)');
      default:
        if (e.error.toString().toLowerCase().contains('socket')) {
          return const ApiException(ApiErrorType.noInternet, 'No internet');
        }
        return ApiException(ApiErrorType.unknown, e.message ?? 'Unknown error');
    }
  }

  @override
  String toString() => 'ApiException($type): $message';
}
