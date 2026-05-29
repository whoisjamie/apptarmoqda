import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/dio_provider.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../../domain/entities/auth_session.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../models/auth_tokens_dto.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    remoteDataSource: ref.watch(authRemoteDataSourceProvider),
    secureStorage: ref.watch(secureStorageServiceProvider),
  );
});

final class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required SecureStorageService secureStorage,
  }) : _remoteDataSource = remoteDataSource,
       _secureStorage = secureStorage;

  final AuthRemoteDataSource _remoteDataSource;
  final SecureStorageService _secureStorage;

  @override
  Future<void> sendSignupOtp({required String phone}) async {
    await _ensureDeviceId();
    await _remoteDataSource.sendSignupOtp(phone: phone);
  }

  @override
  Future<AuthSession?> verifySignupOtp({
    required String phone,
    required String otp,
  }) async {
    await _ensureDeviceId();
    final tokens = await _remoteDataSource.verifySignupOtp(
      phone: phone,
      otp: otp,
    );
    return _saveTokensIfPresent(tokens);
  }

  @override
  Future<AuthSession?> createAccount({
    required String phone,
    required String username,
    required String password,
    String? firstName,
    String? lastName,
  }) async {
    await _ensureDeviceId();
    final tokens = await _remoteDataSource.createAccount(
      phone: phone,
      username: username,
      password: password,
      firstName: firstName,
      lastName: lastName,
    );
    return _saveTokensIfPresent(tokens);
  }

  @override
  Future<AuthSession> signIn({
    required String phone,
    required String password,
  }) async {
    final deviceId = await _ensureDeviceId();
    final tokens = await _remoteDataSource.signIn(
      phone: phone,
      password: password,
    );
    await _secureStorage.saveTokens(
      AuthTokens(accessToken: tokens.access, refreshToken: tokens.refresh),
    );

    return AuthSession(
      accessToken: tokens.access,
      refreshToken: tokens.refresh,
      deviceId: deviceId,
    );
  }

  @override
  Future<void> sendForgotOtp({required String phone}) async {
    await _ensureDeviceId();
    await _remoteDataSource.sendForgotOtp(phone: phone);
  }

  @override
  Future<void> verifyForgotOtp({
    required String phone,
    required String otp,
  }) async {
    await _ensureDeviceId();
    await _remoteDataSource.verifyForgotOtp(phone: phone, otp: otp);
  }

  @override
  Future<void> resetPassword({
    required String phone,
    required String password,
  }) async {
    await _ensureDeviceId();
    await _remoteDataSource.resetPassword(phone: phone, password: password);
  }

  @override
  Future<bool> checkUsername(String username) {
    return _remoteDataSource.checkUsername(username);
  }

  @override
  Future<bool> checkPhone(String phone) {
    return _remoteDataSource.checkPhone(phone);
  }

  @override
  Future<AuthSession?> restoreSession() async {
    final tokens = await _secureStorage.readTokens();
    final deviceId = await _secureStorage.readDeviceId();

    if (tokens == null || deviceId == null) {
      return null;
    }

    return AuthSession(
      accessToken: tokens.accessToken,
      refreshToken: tokens.refreshToken,
      deviceId: deviceId,
    );
  }

  @override
  Future<void> signOut() {
    return _secureStorage.clearSession();
  }

  Future<AuthSession?> _saveTokensIfPresent(AuthTokensDto? tokens) async {
    if (tokens == null || !tokens.isValid) {
      return null;
    }

    final deviceId = await _ensureDeviceId();
    await _secureStorage.saveTokens(
      AuthTokens(accessToken: tokens.access, refreshToken: tokens.refresh),
    );

    return AuthSession(
      accessToken: tokens.access,
      refreshToken: tokens.refresh,
      deviceId: deviceId,
    );
  }

  Future<String> _ensureDeviceId() async {
    final existingDeviceId = await _secureStorage.readDeviceId();
    if (existingDeviceId != null && existingDeviceId.isNotEmpty) {
      return existingDeviceId;
    }

    final deviceId = _generateDeviceId();
    await _secureStorage.saveDeviceId(deviceId);
    return deviceId;
  }

  String _generateDeviceId() {
    final timestamp = DateTime.now().microsecondsSinceEpoch.toRadixString(16);
    final random = Random.secure().nextInt(0x7fffffff).toRadixString(16);
    return 'mobile-$timestamp-$random';
  }
}
