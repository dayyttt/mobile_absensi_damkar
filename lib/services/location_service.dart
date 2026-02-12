import 'package:geolocator/geolocator.dart';
import 'package:safe_device/safe_device.dart';

class LocationService {
  static Future<bool> isMockLocationEnabled() async {
    try {
      // Check if mock location is enabled
      bool isMockLocation = await SafeDevice.isMockLocation;
      
      return isMockLocation;
    } catch (e) {
      print('Error checking mock location: $e');
      return false;
    }
  }

  static Future<Position?> getCurrentLocation() async {
    try {
      // Check if mock location is enabled
      bool isMock = await isMockLocationEnabled();
      
      if (isMock) {
        throw Exception('Fake GPS terdeteksi! Matikan aplikasi fake GPS untuk melanjutkan.');
      }

      // Check permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception('Izin lokasi ditolak');
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception('Izin lokasi ditolak permanen. Aktifkan di pengaturan.');
      }

      // Get current position
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      return position;
    } catch (e) {
      rethrow;
    }
  }
}
