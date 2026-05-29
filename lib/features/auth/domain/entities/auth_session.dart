final class AuthSession {
  const AuthSession({
    required this.accessToken,
    required this.refreshToken,
    required this.deviceId,
  });

  final String accessToken;
  final String refreshToken;
  final String deviceId;
}
