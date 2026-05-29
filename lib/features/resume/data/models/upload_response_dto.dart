final class UploadResponseDto {
  const UploadResponseDto({required this.url, required this.name});

  final String url;
  final String name;

  factory UploadResponseDto.fromJson(Object? json) {
    final map = json is Map<String, dynamic> ? json : const {};
    final file = map['file'];
    final fileMap = file is Map<String, dynamic> ? file : const {};

    return UploadResponseDto(
      url: _string(
        map['url'] ??
            map['path'] ??
            map['resumeUrl'] ??
            map['avatarUrl'] ??
            fileMap['url'] ??
            fileMap['path'],
      ),
      name: _string(map['name'] ?? fileMap['name'] ?? fileMap['filename']),
    );
  }

  static String _string(Object? value) => value?.toString().trim() ?? '';
}
