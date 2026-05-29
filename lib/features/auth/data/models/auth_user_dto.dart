final class AuthUserDto {
  const AuthUserDto({
    this.id,
    this.username,
    this.phone,
    this.firstName,
    this.lastName,
  });

  final String? id;
  final String? username;
  final String? phone;
  final String? firstName;
  final String? lastName;

  factory AuthUserDto.fromJson(Map<String, dynamic> json) {
    return AuthUserDto(
      id: json['_id']?.toString() ?? json['id']?.toString(),
      username: json['username']?.toString(),
      phone: json['phone']?.toString(),
      firstName: json['first']?.toString() ?? json['firstname']?.toString(),
      lastName: json['last']?.toString() ?? json['lastname']?.toString(),
    );
  }
}
