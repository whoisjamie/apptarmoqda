import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/api/dio_provider.dart';
import '../models/notifications_response_dto.dart';

final notificationsRemoteDataSourceProvider =
    Provider<NotificationsRemoteDataSource>((ref) {
      return NotificationsRemoteDataSource(ref.watch(apiClientProvider));
    });

final class NotificationsRemoteDataSource {
  const NotificationsRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<NotificationsResponseDto> getNotifications({
    bool unreadOnly = false,
    int page = 1,
    int limit = 50,
  }) async {
    final data = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.notifications.list,
      queryParameters: {'unreadOnly': unreadOnly, 'page': page, 'limit': limit},
      decoder: _mapOrEmpty,
    );
    return NotificationsResponseDto.fromJson(data ?? const <String, dynamic>{});
  }

  Future<void> markRead(List<String> ids) async {
    await _apiClient.put<Object?>(
      ApiEndpoints.notifications.markRead,
      data: {'ids': ids},
    );
  }

  Future<void> deleteOne(String id) async {
    await _apiClient.delete<Object?>(
      ApiEndpoints.notifications.deleteOne,
      data: {'id': id},
    );
  }

  Future<void> deleteMultiple(List<String> ids) async {
    await _apiClient.delete<Object?>(
      ApiEndpoints.notifications.deleteMultiple,
      data: {'ids': ids},
    );
  }

  static Map<String, dynamic> _mapOrEmpty(Object? json) {
    if (json is Map<String, dynamic>) return json;
    return const <String, dynamic>{};
  }
}
