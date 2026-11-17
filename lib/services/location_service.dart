import 'package:geolocator/geolocator.dart';

class LocationService {
  // Check & request location permission
  static Future<bool> handlePermission() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        await Geolocator.openLocationSettings();
        return false;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.deniedForever) {
        await Geolocator.openAppSettings();
        return false;
      }

      return permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always;
    } catch (_) {
      return false;
    }
  }

  // Get current device GPS position (asks for permission if needed)
  static Future<Position?> getCurrentPosition() async {
    try {
      final hasPermission = await handlePermission();
      if (!hasPermission) return null;
      return await getBestPosition();
    } catch (_) {
      return null;
    }
  }

  /// Fast, never-hanging position lookup (permission must already be granted):
  /// 1. a recent last-known position (under 2 minutes old) is returned instantly;
  /// 2. otherwise a fresh GPS fix, waiting at most 10 seconds (indoors GPS can take forever);
  /// 3. if that times out, any last-known position; null if none exists.
  static Future<Position?> getBestPosition() async {
    Position? lastKnown;
    try {
      lastKnown = await Geolocator.getLastKnownPosition();
      if (lastKnown != null && DateTime.now().difference(lastKnown.timestamp) < const Duration(minutes: 2)) {
        return lastKnown;
      }
    } catch (_) {
      // Not supported on some platforms (e.g. web); continue with a fresh fix.
    }

    try {
      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 10),
        ),
      );
    } catch (_) {
      return lastKnown;
    }
  }

  /// Address text for a GPS position. There is no reverse-geocoding service yet, so the real
  /// coordinates are shown (riders can open them in maps) instead of a made-up place name.
  static String formatCoordinates(double lat, double lng) {
    return 'GPS Location (${lat.toStringAsFixed(5)}, ${lng.toStringAsFixed(5)})';
  }

  static Future<String?> getAddressFromCoordinates(double lat, double lng) async {
    return formatCoordinates(lat, lng);
  }
}
