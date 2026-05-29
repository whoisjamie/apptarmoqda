import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/api/dio_provider.dart';
import '../models/auth_tokens_dto.dart';

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthRemoteDataSource(ref.watch(apiClientProvider));
});

final class AuthRemoteDataSource {
  const AuthRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<void> sendSignupOtp({required String phone}) async {
    await _apiClient.post<Object?>(
      ApiEndpoints.auth.mobileSignupOtp,
      data: {'phone': phone},
    );
  }

  Future<AuthTokensDto?> verifySignupOtp({
    required String phone,
    required String otp,
  }) async {
    final data = await _apiClient.post<Map<String, dynamic>?>(
      ApiEndpoints.auth.mobileSignupVerify,
      data: {'phone': phone, 'otp': otp},
      decoder: _mapOrNull,
    );
    return _tokensFrom(data);
  }

  Future<AuthTokensDto?> createAccount({
    required String phone,
    required String username,
    required String password,
    String? firstName,
    String? lastName,
  }) async {
    final data = await _apiClient.post<Map<String, dynamic>?>(
      ApiEndpoints.auth.mobileSignupCreate,
      data: {
        'phone': phone,
        'username': username,
        'password': password,
        if (firstName != null && firstName.isNotEmpty) 'first': firstName,
        if (lastName != null && lastName.isNotEmpty) 'last': lastName,
      },
      decoder: _mapOrNull,
    );
    return _tokensFrom(data);
  }

  Future<AuthTokensDto> signIn({
    required String phone,
    required String password,
  }) async {
    final data = await _apiClient.post<Map<String, dynamic>?>(
      ApiEndpoints.auth.mobileSignin,
      data: {'phone': phone, 'password': password},
      decoder: _mapOrNull,
    );
    final tokens = _tokensFrom(data);

    if (tokens == null || !tokens.isValid) {
      throw const FormatException('Invalid auth token response.');
    }

    return tokens;
  }

  Future<void> sendForgotOtp({required String phone}) async {
    await _apiClient.post<Object?>(
      ApiEndpoints.auth.mobileForgotPasswordOtp,
      data: {'phone': phone},
    );
  }

  Future<void> verifyForgotOtp({
    required String phone,
    required String otp,
  }) async {
    await _apiClient.post<Object?>(
      ApiEndpoints.auth.mobileForgotPasswordVerify,
      data: {'phone': phone, 'otp': otp},
    );
  }

  Future<void> resetPassword({
    required String phone,
    required String password,
  }) async {
    await _apiClient.post<Object?>(
      ApiEndpoints.auth.mobileForgotPasswordReset,
      data: {'phone': phone, 'password': password},
    );
  }

  Future<bool> checkUsername(String username) async {
    await _apiClient.get<Object?>(
      ApiEndpoints.auth.usernameAvailability(username),
    );
    return true;
  }

  Future<bool> checkPhone(String phone) async {
    await _apiClient.get<Object?>(ApiEndpoints.auth.phoneAvailability(phone));
    return true;
  }

  static Map<String, dynamic>? _mapOrNull(Object? json) {
    if (json is Map<String, dynamic>) {
      return json;
    }
    return null;
  }

  static AuthTokensDto? _tokensFrom(Map<String, dynamic>? data) {
    if (data == null) {
      return null;
    }

    final direct = AuthTokensDto.fromJson(data);
    if (direct.isValid) {
      return direct;
    }

    final nested = data['tokens'] ?? data['session'] ?? data['auth'];
    if (nested is Map<String, dynamic>) {
      final nestedTokens = AuthTokensDto.fromJson(nested);
      if (nestedTokens.isValid) {
        return nestedTokens;
      }
    }

    return null;
  }
}
