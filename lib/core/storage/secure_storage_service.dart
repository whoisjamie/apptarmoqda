import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../utils/logger.dart';

final class AuthTokens {
  const AuthTokens({required this.accessToken, required this.refreshToken});

  final String accessToken;
  final String refreshToken;
}

final class SecureStorageService {
  const SecureStorageService({
    FlutterSecureStorage storage = const FlutterSecureStorage(),
  }) : _storage = storage;

  static const _accessTokenKey = 'auth.access_token';
  static const _refreshTokenKey = 'auth.refresh_token';
  static const _deviceIdKey = 'auth.device_id';

  final FlutterSecureStorage _storage;

  Future<void> saveTokens(AuthTokens tokens) async {
    AppLogger.debug('Secure storage save auth tokens');
    await Future.wait([
      _storage.write(key: _accessTokenKey, value: tokens.accessToken),
      _storage.write(key: _refreshTokenKey, value: tokens.refreshToken),
    ]);
  }

  Future<AuthTokens?> readTokens() async {
    final accessToken = await readAccessToken();
    final refreshToken = await readRefreshToken();
    AppLogger.debug(
      'Secure storage read auth tokens',
      fields: {
        'hasAccessToken': accessToken != null,
        'hasRefreshToken': refreshToken != null,
      },
    );

    if (accessToken == null || refreshToken == null) {
      return null;
    }

    return AuthTokens(accessToken: accessToken, refreshToken: refreshToken);
  }

  Future<String?> readAccessToken() {
    return _storage.read(key: _accessTokenKey);
  }

  Future<String?> readRefreshToken() {
    return _storage.read(key: _refreshTokenKey);
  }

  Future<void> clearTokens() async {
    AppLogger.debug('Secure storage clear auth tokens');
    await Future.wait([
      _storage.delete(key: _accessTokenKey),
      _storage.delete(key: _refreshTokenKey),
    ]);
  }

  Future<void> saveDeviceId(String deviceId) {
    AppLogger.debug('Secure storage save device id');
    return _storage.write(key: _deviceIdKey, value: deviceId);
  }

  Future<String?> readDeviceId() async {
    final deviceId = await _storage.read(key: _deviceIdKey);
    AppLogger.debug(
      'Secure storage read device id',
      fields: {'hasDeviceId': deviceId != null},
    );
    return deviceId;
  }

  Future<void> clearSession() async {
    AppLogger.debug('Secure storage clear session');
    await Future.wait([clearTokens(), _storage.delete(key: _deviceIdKey)]);
  }
}
