import 'app_service.dart';

abstract class LocationService extends AppService {
  /// Requests location permission from the OS.
  /// Returns `true` if granted (either "while in use" or "always").
  Future<bool> requestPermission();

  /// Returns the device's current GPS position as a record.
  Future<({double lat, double lng})> getCurrentLocation();

  /// Emits the device's position whenever it changes meaningfully.
  Stream<({double lat, double lng})> watchLocation();
}
