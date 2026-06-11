import 'package:dio/dio.dart';

import '../utils/logger.dart';
import 'api_exception.dart';
import 'api_response.dart';

final class ApiClient {
  const ApiClient(this._dio);

  final Dio _dio;

  Future<T?> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    T Function(Object? json)? decoder,
  }) {
    return _request<T>(
      path,
      method: 'GET',
      queryParameters: queryParameters,
      decoder: decoder,
    );
  }

  Future<T?> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    T Function(Object? json)? decoder,
  }) {
    return _request<T>(
      path,
      method: 'POST',
      data: data,
      queryParameters: queryParameters,
      decoder: decoder,
    );
  }

  Future<T?> put<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    T Function(Object? json)? decoder,
  }) {
    return _request<T>(
      path,
      method: 'PUT',
      data: data,
      queryParameters: queryParameters,
      decoder: decoder,
    );
  }

  Future<T?> delete<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    T Function(Object? json)? decoder,
  }) {
    return _request<T>(
      path,
      method: 'DELETE',
      data: data,
      queryParameters: queryParameters,
      decoder: decoder,
    );
  }

  Future<T?> upload<T>(
    String path, {
    required String filePath,
    required String fileName,
    String fieldName = 'file',
    Map<String, dynamic>? fields,
    T Function(Object? json)? decoder,
  }) async {
    final formData = FormData.fromMap({
      ...?fields,
      fieldName: await MultipartFile.fromFile(filePath, filename: fileName),
    });

    return _request<T>(
      path,
      method: 'POST',
      data: formData,
      contentType: Headers.multipartFormDataContentType,
      decoder: decoder,
    );
  }

  Future<T?> _request<T>(
    String path, {
    required String method,
    Object? data,
    Map<String, dynamic>? queryParameters,
    String? contentType,
    T Function(Object? json)? decoder,
  }) async {
    try {
      AppLogger.debug(
        'API request start',
        fields: {
          'method': method,
          'path': path,
          'query': queryParameters,
          'contentType': contentType,
          'body': _bodySummary(data),
        },
      );
      final response = await _dio.request<Object?>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(method: method, contentType: contentType),
      );

      return _parseEnvelope<T>(response.data, decoder);
    } on DioException catch (error) {
      AppLogger.error(
        'API request failed before envelope parsing',
        fields: {
          'method': method,
          'path': path,
          'statusCode': error.response?.statusCode,
          'type': error.type.name,
        },
      );
      throw ApiException.fromDio(error);
    }
  }

  T? _parseEnvelope<T>(
    Object? responseData,
    T Function(Object? json)? decoder,
  ) {
    if (responseData is! Map<String, dynamic>) {
      AppLogger.error(
        'API invalid response: expected JSON object',
        fields: {'shape': AppLogger.shapeOf(responseData)},
      );
      throw const ApiException(
        code: 'invalid_response',
        message: 'The server returned an invalid response.',
      );
    }

    if (!responseData.containsKey('ok')) {
      if (decoder != null) {
        AppLogger.debug(
          'API response without envelope decoded directly',
          fields: {'keys': responseData.keys.toList()},
        );
        return decoder(responseData);
      }

      AppLogger.error(
        'API invalid response: missing ok envelope field',
        fields: {'keys': responseData.keys.toList()},
      );
      throw const ApiException(
        code: 'invalid_response',
        message: 'The server returned an invalid response.',
      );
    }

    final response = ApiResponse<T>.fromJson(
      responseData,
      decoder ?? (json) => json as T,
    );

    if (response.ok) {
      AppLogger.debug(
        'API envelope ok',
        fields: {'dataShape': AppLogger.shapeOf(response.data)},
      );
      return response.data;
    }

    AppLogger.warning(
      'API envelope error',
      fields: {
        'code': response.error?.code,
        'message': response.error?.message,
      },
    );
    throw ApiException(
      code: response.error?.code ?? 'api_error',
      message: response.error?.message ?? 'Request failed.',
    );
  }

  Object? _bodySummary(Object? data) {
    if (data is FormData) {
      return {
        'type': 'multipart',
        'fieldKeys': data.fields.map((field) => field.key).toList(),
        'fileFieldKeys': data.files.map((file) => file.key).toList(),
        'fileCount': data.files.length,
      };
    }

    return AppLogger.sanitizeForLog(data);
  }
}
