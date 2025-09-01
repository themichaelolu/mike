import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  /// Request microphone permission
  static Future<bool> requestMicrophonePermission() async {
    final status = await Permission.microphone.status;

    if (status.isGranted) {
      return true;
    }

    if (status.isDenied || status.isRestricted) {
      final result = await Permission.microphone.request();
      return result.isGranted;
    }

    // For permanently denied (user selected "Don't ask again")
    if (status.isPermanentlyDenied) {
      openAppSettings(); // Opens device settings so user can enable manually
    }

    return false;
  }
}
