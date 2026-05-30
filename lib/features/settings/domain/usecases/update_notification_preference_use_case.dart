import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/settings_local_repository_impl.dart';
import '../repositories/settings_local_repository.dart';

final updateNotificationPreferenceUseCaseProvider =
    FutureProvider<UpdateNotificationPreferenceUseCase>((ref) async {
      return UpdateNotificationPreferenceUseCase(
        await ref.watch(settingsLocalRepositoryProvider.future),
      );
    });

final class UpdateNotificationPreferenceUseCase {
  const UpdateNotificationPreferenceUseCase(this._repository);

  final SettingsLocalRepository _repository;

  Future<void> call({
    required NotificationPreference preference,
    required bool value,
  }) {
    return _repository.updateNotificationPreference(
      preference: preference,
      value: value,
    );
  }
}
