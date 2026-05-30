import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/settings_local_repository_impl.dart';
import '../entities/app_language.dart';
import '../repositories/settings_local_repository.dart';

final updateLanguageUseCaseProvider = FutureProvider<UpdateLanguageUseCase>((
  ref,
) async {
  return UpdateLanguageUseCase(
    await ref.watch(settingsLocalRepositoryProvider.future),
  );
});

final class UpdateLanguageUseCase {
  const UpdateLanguageUseCase(this._repository);

  final SettingsLocalRepository _repository;

  Future<void> call(AppLanguage language) {
    return _repository.updateLanguage(language);
  }
}
