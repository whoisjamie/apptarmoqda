import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/config/app_config.dart';
import '../storage/secure_storage_service.dart';
import '../utils/logger.dart';
import 'api_client.dart';

final secureStorageServiceProvider = Provider<SecureStorageService>((ref) {
  return const SecureStorageService();
});

final dioProvider = Provider<Dio>((ref) {
  final secureStorage = ref.watch(secureStorageServiceProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: AppConfig.apiBaseUrl,
      connectTimeout: const Duration(seconds: 20),
      sendTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
      headers: const {
        Headers.acceptHeader: Headers.jsonContentType,
        Headers.contentTypeHeader: Headers.jsonContentType,
      },
    ),
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        final requestId = DateTime.now().microsecondsSinceEpoch.toRadixString(
          16,
        );
        options.extra['requestId'] = requestId;
        options.extra['startedAt'] = DateTime.now();

        final accessToken = await secureStorage.readAccessToken();
        final refreshToken = await secureStorage.readRefreshToken();
        final deviceId = await secureStorage.readDeviceId();

        if (accessToken != null) {
          options.headers['access'] = accessToken;
        }
        if (refreshToken != null) {
          options.headers['refresh'] = refreshToken;
        }
        if (deviceId != null) {
          options.headers['deviceid'] = deviceId;
        }

        AppLogger.debug(
          'HTTP request',
          fields: {
            'id': requestId,
            'method': options.method,
            'path': options.path,
            'query': options.queryParameters,
            'headers': options.headers,
            'body': _requestBodySummary(options.data),
          },
        );

        handler.next(options);
      },
      onResponse: (response, handler) {
        final options = response.requestOptions;
        AppLogger.debug(
          'HTTP response',
          fields: {
            'id': options.extra['requestId'],
            'method': options.method,
            'path': options.path,
            'statusCode': response.statusCode,
            'durationMs': _durationMs(options),
            'bodyShape': AppLogger.shapeOf(response.data),
          },
        );

        handler.next(response);
      },
      onError: (error, handler) {
        final options = error.requestOptions;
        AppLogger.error(
          'HTTP error',
          fields: {
            'id': options.extra['requestId'],
            'method': options.method,
            'path': options.path,
            'statusCode': error.response?.statusCode,
            'type': error.type.name,
            'durationMs': _durationMs(options),
            'responseShape': AppLogger.shapeOf(error.response?.data),
            'message': error.message,
          },
        );

        handler.next(error);
      },
    ),
  );

  return dio;
});

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(ref.watch(dioProvider));
});

Object? _requestBodySummary(Object? data) {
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

int? _durationMs(RequestOptions options) {
  final startedAt = options.extra['startedAt'];
  if (startedAt is! DateTime) {
    return null;
  }

  return DateTime.now().difference(startedAt).inMilliseconds;
}
