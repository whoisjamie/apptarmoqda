import 'package:permission_handler/permission_handler.dart';

import 'permission_state.dart';

final class PermissionService {
  const PermissionService();

  Future<AppPermissionStatus> check(AppPermissionKind kind) async {
    final permission = _permissionFor(kind);
    return _mapStatus(await permission.status);
  }

  Future<AppPermissionStatus> request(AppPermissionKind kind) async {
    final permission = _permissionFor(kind);
    return _mapStatus(await permission.request());
  }

  Future<bool> openAppSettingsPage() {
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
