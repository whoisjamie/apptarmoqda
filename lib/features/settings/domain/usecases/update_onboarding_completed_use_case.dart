import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/settings_local_repository_impl.dart';
import '../repositories/settings_local_repository.dart';

final updateOnboardingCompletedUseCaseProvider =
    FutureProvider<UpdateOnboardingCompletedUseCase>((ref) async {
      return UpdateOnboardingCompletedUseCase(
        await ref.watch(settingsLocalRepositoryProvider.future),
      );
    });

final class UpdateOnboardingCompletedUseCase {
  const UpdateOnboardingCompletedUseCase(this._repository);

  final SettingsLocalRepository _repository;

  Future<void> call({required bool value}) {
    return _repository.updateOnboardingCompleted(value: value);
  }
}
