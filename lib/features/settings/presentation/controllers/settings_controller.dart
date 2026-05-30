import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/app_language.dart';
import '../../domain/repositories/settings_local_repository.dart';
import '../../domain/usecases/get_local_settings_use_case.dart';
import '../../domain/usecases/update_language_use_case.dart';
import '../../domain/usecases/update_notification_preference_use_case.dart';
import '../../domain/usecases/update_onboarding_completed_use_case.dart';
import 'settings_state.dart';

final settingsControllerProvider =
    StateNotifierProvider<SettingsController, SettingsState>((ref) {
      return SettingsController(ref);
    });

final class SettingsController extends StateNotifier<SettingsState> {
  SettingsController(this._ref) : super(const SettingsState()) {
    load();
  }

  final Ref _ref;

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final useCase = await _ref.read(getLocalSettingsUseCaseProvider.future);
      final settings = await useCase();
      state = state.copyWith(isLoading: false, settings: settings);
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Sozlamalarni yuklab bo‘lmadi.',
      );
    }
  }

  Future<bool> updateLanguage(AppLanguage language) async {
    return _save(() async {
      final useCase = await _ref.read(updateLanguageUseCaseProvider.future);
      await useCase(language);
      state = state.copyWith(
        settings: state.settings.copyWith(language: language),
      );
    });
  }

  Future<bool> updateOnboardingCompleted({required bool value}) async {
    return _save(() async {
      final useCase = await _ref.read(
        updateOnboardingCompletedUseCaseProvider.future,
      );
      await useCase(value: value);
      state = state.copyWith(
        settings: state.settings.copyWith(onboardingCompleted: value),
      );
    });
  }

  Future<bool> updateNotificationPreference({
    required NotificationPreference preference,
    required bool value,
  }) async {
    return _save(() async {
      final useCase = await _ref.read(
        updateNotificationPreferenceUseCaseProvider.future,
      );
      await useCase(preference: preference, value: value);
      state = state.copyWith(
        settings: switch (preference) {
          NotificationPreference.newMessages => state.settings.copyWith(
            newMessagesEnabled: value,
          ),
          NotificationPreference.applicationUpdates => state.settings.copyWith(
            applicationUpdatesEnabled: value,
          ),
          NotificationPreference.interviewReminders => state.settings.copyWith(
            interviewRemindersEnabled: value,
          ),
          NotificationPreference.safetyNotices => state.settings.copyWith(
            safetyNoticesEnabled: value,
          ),
        },
      );
    });
  }

  Future<bool> _save(Future<void> Function() action) async {
    state = state.copyWith(isSaving: true, clearError: true);
    try {
      await action();
      state = state.copyWith(isSaving: false);
      return true;
    } catch (_) {
      state = state.copyWith(
        isSaving: false,
        errorMessage: 'Sozlamani saqlab bo‘lmadi.',
      );
      return false;
    }
  }
}
