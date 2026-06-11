import 'package:permission_handler/permission_handler.dart';

import '../utils/logger.dart';
import 'permission_state.dart';

final class PermissionService {
  const PermissionService();

  Future<AppPermissionStatus> check(AppPermissionKind kind) async {
    final permission = _permissionFor(kind);
    final status = _mapStatus(await permission.status);
    AppLogger.debug(
      'Permission status checked',
      fields: {'permission': kind.name, 'status': status.name},
    );
    return status;
  }

  Future<AppPermissionStatus> request(AppPermissionKind kind) async {
    final permission = _permissionFor(kind);
    final status = _mapStatus(await permission.request());
    AppLogger.debug(
      'Permission requested',
      fields: {'permission': kind.name, 'status': status.name},
    );
    return status;
  }

  Future<bool> openAppSettingsPage() {
    AppLogger.debug('Opening app settings page');
    return openAppSettings();
  }

  Permission _permissionFor(AppPermissionKind kind) {
    return switch (kind) {
      AppPermissionKind.photos => Permission.photos,
      AppPermissionKind.files => Permission.storage,
      AppPermissionKind.notifications => Permission.notification,
      AppPermissionKind.location => Permission.locationWhenInUse,
    };
  }

  AppPermissionStatus _mapStatus(PermissionStatus status) {
    if (status.isGranted) {
      return AppPermissionStatus.granted;
    }
    if (status.isPermanentlyDenied) {
      return AppPermissionStatus.permanentlyDenied;
    }
    if (status.isRestricted) {
      return AppPermissionStatus.restricted;
    }
    if (status.isLimited) {
      return AppPermissionStatus.limited;
    }
    if (status.isDenied) {
      return AppPermissionStatus.denied;
    }

    return AppPermissionStatus.serviceDisabled;
  }
}
