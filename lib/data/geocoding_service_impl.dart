import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/services/geocoding_service.dart';

/// Geocodes addresses using the free Nominatim OpenStreetMap API.
/// No API key required. Rate-limit: 1 req/s — acceptable for manual entry.
class NominatimGeocodingServiceImpl extends GeocodingService {
  static const String _baseUrl = 'https://nominatim.openstreetmap.org/search';
  static const String _userAgent = 'WorkAroundJobApp/1.0';

  @override
  Future<void> init() async {}

  @override
  Future<void> dispose() async {}

  @override
  Future<({double lat, double lng, String label})?> search(String query) async {
    if (query.trim().isEmpty) return null;

    final uri = Uri.parse(_baseUrl).replace(queryParameters: {
      'q': query.trim(),
      'format': 'json',
      'limit': '1',
      'addressdetails': '0',
    });

    try {
      final response = await http.get(
        uri,
        headers: {
          'User-Agent': _userAgent,
          'Accept-Language': 'en',
        },
      );

      if (response.statusCode != 200) return null;

      final List<dynamic> results = json.decode(response.body) as List<dynamic>;
      if (results.isEmpty) return null;

      final Map<String, dynamic> first = results.first as Map<String, dynamic>;
      final double lat = double.tryParse(first['lat'] as String? ?? '') ?? 0.0;
      final double lng = double.tryParse(first['lon'] as String? ?? '') ?? 0.0;
      final String label = (first['display_name'] as String? ?? query)
          .split(',')
          .take(2)
          .join(',')
          .trim();

      return (lat: lat, lng: lng, label: label);
    } catch (_) {
      return null;
    }
  }
}
