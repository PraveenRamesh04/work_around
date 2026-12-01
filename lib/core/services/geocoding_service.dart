import 'app_service.dart';

abstract class GeocodingService extends AppService {
  /// Geocodes [query] (city name, address, landmark) via Nominatim.
  /// Returns a record with the best-match lat/lng and a human-readable [label],
  /// or `null` when nothing is found.
  Future<({double lat, double lng, String label})?> search(String query);
}
