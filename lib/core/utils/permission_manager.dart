import 'package:permission_handler/permission_handler.dart' as ph;

enum Permission {
  camera,
  storage,
}

class PermissionManager {
  static Future<void> askForPermission(Permission permission) async {
    switch (permission) {
      case Permission.camera:
        await ph.Permission.camera.request();
        break;
      case Permission.storage:
        // Request both storage and photos depending on platform support.
        await ph.Permission.storage.request();
        await ph.Permission.photos.request();
        break;
    }
  }
}

