import 'package:geolocator/geolocator.dart';

import '../core/exceptions/exceptions.dart';
import '../core/services/location_service.dart';

class LocationServiceImpl extends LocationService {
  @override
  Future<void> init() async {
    // Nothing to initialise — geolocator is ready out of the box.
  }

  @override
  Future<void> dispose() async {}

  @override
  Future<bool> requestPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    return permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always;
  }

  @override
  Future<({double lat, double lng})> getCurrentLocation() async {
    final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw LocationPermissionDeniedException();
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw LocationPermissionDeniedException();
    }

    final Position pos = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.medium,
        timeLimit: Duration(seconds: 10),
      ),
    );

    return (lat: pos.latitude, lng: pos.longitude);
  }

  @override
  Stream<({double lat, double lng})> watchLocation() {
    return Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.medium,
        distanceFilter: 100, // metres
      ),
    ).map((Position p) => (lat: p.latitude, lng: p.longitude));
  }
}
