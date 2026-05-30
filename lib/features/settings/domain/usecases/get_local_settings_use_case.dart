import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/settings_local_repository_impl.dart';
import '../entities/local_app_settings.dart';
import '../repositories/settings_local_repository.dart';

final getLocalSettingsUseCaseProvider = FutureProvider<GetLocalSettingsUseCase>(
  (ref) async {
    return GetLocalSettingsUseCase(
      await ref.watch(settingsLocalRepositoryProvider.future),
    );
  },
);

final class GetLocalSettingsUseCase {
  const GetLocalSettingsUseCase(this._repository);

  final SettingsLocalRepository _repository;

  Future<LocalAppSettings> call() {
    return _repository.getSettings();
  }
}
