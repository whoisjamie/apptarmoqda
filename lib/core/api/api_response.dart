final class ApiResponse<T> {
  const ApiResponse({required this.ok, this.data, this.error});

  final bool ok;
  final T? data;
  final ApiError? error;

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) {
    final errorJson = json['error'];

    return ApiResponse<T>(
      ok: json['ok'] == true,
      data: json.containsKey('data') ? fromJsonT(json['data']) : null,
      error: errorJson is Map<String, dynamic>
          ? ApiError.fromJson(errorJson)
          : null,
    );
  }
}

final class ApiError {
  const ApiError({required this.code, required this.message});

  final String code;
  final String message;

  factory ApiError.fromJson(Map<String, dynamic> json) {
    return ApiError(
      code: json['code']?.toString() ?? 'api_error',
      message: json['message']?.toString() ?? 'Request failed.',
    );
  }
}
