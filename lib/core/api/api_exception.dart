import 'package:dio/dio.dart';

final class ApiException implements Exception {
  const ApiException({
    required this.code,
    required this.message,
    this.statusCode,
  });

  final String code;
  final String message;
  final int? statusCode;

  factory ApiException.fromDio(DioException error) {
    final response = error.response;
    final data = response?.data;

    if (data is Map<String, dynamic>) {
      final envelopeError = data['error'];
      if (envelopeError is Map<String, dynamic>) {
        return ApiException(
          code: envelopeError['code']?.toString() ?? 'api_error',
          message: envelopeError['message']?.toString() ?? 'Request failed.',
          statusCode: response?.statusCode,
        );
      }
    }

    return ApiException(
      code: _codeFor(error),
      message: _messageFor(error),
      statusCode: response?.statusCode,
    );
  }

  static String _codeFor(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'timeout';
      case DioExceptionType.badResponse:
        return 'http_${error.response?.statusCode ?? 'error'}';
      case DioExceptionType.cancel:
        return 'request_cancelled';
      case DioExceptionType.connectionError:
        return 'network_error';
      case DioExceptionType.badCertificate:
        return 'bad_certificate';
      case DioExceptionType.unknown:
        return 'unknown_error';
    }
  }

  static String _messageFor(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'The request timed out. Please try again.';
      case DioExceptionType.badResponse:
        return 'The server returned an unexpected response.';
      case DioExceptionType.cancel:
        return 'The request was cancelled.';
      case DioExceptionType.connectionError:
        return 'Please check your internet connection and try again.';
      case DioExceptionType.badCertificate:
        return 'A secure connection could not be established.';
      case DioExceptionType.unknown:
        return error.message ?? 'Something went wrong. Please try again.';
    }
  }

  @override
  String toString() => 'ApiException($code, status: $statusCode)';
}
