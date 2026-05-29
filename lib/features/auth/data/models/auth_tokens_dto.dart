final class AuthTokensDto {
  const AuthTokensDto({required this.access, required this.refresh});

  final String access;
  final String refresh;

  factory AuthTokensDto.fromJson(Map<String, dynamic> json) {
    return AuthTokensDto(
      access: json['access']?.toString() ?? '',
      refresh: json['refresh']?.toString() ?? '',
    );
  }

  bool get isValid => access.isNotEmpty && refresh.isNotEmpty;
}
