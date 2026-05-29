import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'env.dart';

abstract final class AppConfig {
  static String get apiBaseUrl {
    const dartDefineValue = String.fromEnvironment(Env.apiBaseUrlKey);
    if (dartDefineValue.isNotEmpty) {
      return dartDefineValue;
    }

    final dotenvValue = dotenv.env[Env.apiBaseUrlKey]?.trim();
    if (dotenvValue != null && dotenvValue.isNotEmpty) {
      return dotenvValue;
    }

    return Env.defaultApiBaseUrl;
  }
}
