import '../../domain/entities/local_app_settings.dart';

final class SettingsState {
  const SettingsState({
    this.isLoading = false,
    this.isSaving = false,
    this.errorMessage,
    this.settings = const LocalAppSettings(),
  });

  final bool isLoading;
  final bool isSaving;
  final String? errorMessage;
  final LocalAppSettings settings;

  SettingsState copyWith({
    bool? isLoading,
    bool? isSaving,
    String? errorMessage,
    bool clearError = false,
    LocalAppSettings? settings,
  }) {
    return SettingsState(
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      settings: settings ?? this.settings,
    );
  }
}
