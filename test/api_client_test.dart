import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarmoqda_candidate/core/api/api_client.dart';

void main() {
  test('upload overrides JSON defaults with multipart content type', () async {
    final adapter = _RecordingAdapter();
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://api.tarmoqda.uz/v1',
        headers: const {Headers.contentTypeHeader: Headers.jsonContentType},
      ),
    )..httpClientAdapter = adapter;
    final file = File(
      '${Directory.systemTemp.path}/tarmoqda-api-client-upload-test.txt',
    );
    await file.writeAsString('resume');
    addTearDown(() => file.delete());

    await ApiClient(dio).upload<Map<String, dynamic>>(
      '/upload/resume',
      filePath: file.path,
      fileName: 'resume.txt',
      decoder: (json) => json! as Map<String, dynamic>,
    );

    expect(
      adapter.options?.contentType,
      startsWith(Headers.multipartFormDataContentType),
    );
  });
}

final class _RecordingAdapter implements HttpClientAdapter {
  RequestOptions? options;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    this.options = options;
    return ResponseBody.fromString(
      '{"ok":true,"data":{"url":"/assets/resume/resume.txt"}}',
      200,
      headers: const {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }
}
