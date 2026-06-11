import 'package:flutter/material.dart';

/// Success/warning palette that adapts to brightness, complementing the
/// Material [ColorScheme] which has no success/warning slots.
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({
    required this.success,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.warning,
    required this.warningContainer,
    required this.onWarningContainer,
  });

  final Color success;
  final Color successContainer;
  final Color onSuccessContainer;
  final Color warning;
  final Color warningContainer;
  final Color onWarningContainer;

  Color get salary => success;

  static const light = AppSemanticColors(
    success: Color(0xFF146C2E),
    successContainer: Color(0xFFA6F4C5),
    onSuccessContainer: Color(0xFF002110),
    warning: Color(0xFF8A5300),
    warningContainer: Color(0xFFFFDDB3),
    onWarningContainer: Color(0xFF2C1700),
  );

  static const dark = AppSemanticColors(
    success: Color(0xFF8BD9A0),
    successContainer: Color(0xFF0F5223),
    onSuccessContainer: Color(0xFFA6F4C5),
    warning: Color(0xFFFFB95C),
    warningContainer: Color(0xFF683F00),
    onWarningContainer: Color(0xFFFFDDB3),
  );

  @override
  AppSemanticColors copyWith({
    Color? success,
    Color? successContainer,
    Color? onSuccessContainer,
    Color? warning,
    Color? warningContainer,
    Color? onWarningContainer,
  }) {
    return AppSemanticColors(
      success: success ?? this.success,
      successContainer: successContainer ?? this.successContainer,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      warning: warning ?? this.warning,
      warningContainer: warningContainer ?? this.warningContainer,
      onWarningContainer: onWarningContainer ?? this.onWarningContainer,
    );
  }

  @override
  AppSemanticColors lerp(AppSemanticColors? other, double t) {
    if (other == null) {
      return this;
    }
    return AppSemanticColors(
      success: Color.lerp(success, other.success, t)!,
      successContainer: Color.lerp(
        successContainer,
        other.successContainer,
        t,
      )!,
      onSuccessContainer: Color.lerp(
        onSuccessContainer,
        other.onSuccessContainer,
        t,
      )!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningContainer: Color.lerp(
        warningContainer,
        other.warningContainer,
        t,
      )!,
      onWarningContainer: Color.lerp(
        onWarningContainer,
        other.onWarningContainer,
        t,
      )!,
    );
  }
}

extension AppSemanticColorsContext on BuildContext {
  AppSemanticColors get semanticColors =>
      Theme.of(this).extension<AppSemanticColors>() ?? AppSemanticColors.light;
}
