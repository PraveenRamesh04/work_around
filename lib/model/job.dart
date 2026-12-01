import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

import 'serializers.dart';

part 'job.g.dart';

abstract class Job implements Built<Job, JobBuilder> {
  factory Job([void Function(JobBuilder)? updates]) = _$Job;

  Job._();

  Map<String, dynamic>? toJson() {
    return serializers.serializeWith(Job.serializer, this)
        as Map<String, dynamic>?;
  }

  static Job? fromJson(Map<String, dynamic> json) {
    return serializers.deserializeWith(Job.serializer, json);
  }

  static Serializer<Job> get serializer => _$jobSerializer;

  static void _initializeBuilder(JobBuilder b) {
    b.tags = ListBuilder<String>();
  }

  String get id;
  String get title;
  String get company;
  String? get description;
  String get location;
  double get latitude;
  double get longitude;
  double? get distanceKm;
  String get sourceUrl;
  String? get employmentType;

  /// ISO-8601 UTC string, e.g. "2024-01-01T00:00:00.000Z"
  String? get postedAt;

  BuiltList<String> get tags;

  /// Convenience factory that maps a raw RapidAPI JSearch `data[]` entry.
  static Job fromRapidApiJson(
    Map<String, dynamic> json, {
    double? userLat,
    double? userLng,
  }) {
    final double jobLat = (json['job_latitude'] as num? ?? 0).toDouble();
    final double jobLng = (json['job_longitude'] as num? ?? 0).toDouble();

    double? distance;
    if (userLat != null && userLng != null) {
      distance = _haversineKm(userLat, userLng, jobLat, jobLng);
    }

    final List<String> tags = <String>[];
    final highlights = json['job_highlights'] as Map<String, dynamic>?;
    if (highlights != null) {
      for (final entry in highlights.entries) {
        final vals = entry.value as List<dynamic>? ?? <dynamic>[];
        tags.addAll(vals.whereType<String>().take(2));
      }
    }

    return Job(
      (JobBuilder b) => b
        ..id = (json['job_id'] as String?) ?? ''
        ..title = (json['job_title'] as String?) ?? 'Unknown'
        ..company = (json['employer_name'] as String?) ?? 'Unknown'
        ..description = json['job_description'] as String?
        ..location = '${json['job_city'] ?? ''}, ${json['job_country'] ?? ''}'
            .trim()
            .replaceAll(RegExp(r'^,\s*|,\s*$'), '')
        ..latitude = jobLat
        ..longitude = jobLng
        ..distanceKm = distance
        ..sourceUrl = (json['job_apply_link'] as String?) ?? ''
        ..employmentType = json['job_employment_type'] as String?
        ..postedAt = json['job_posted_at_datetime_utc'] as String?
        ..tags = ListBuilder<String>(tags),
    );
  }
}

double _haversineKm(double lat1, double lon1, double lat2, double lon2) {
  const double r = 6371.0;
  final double dLat = _rad(lat2 - lat1);
  final double dLon = _rad(lon2 - lon1);
  final double a =
      _sin2(dLat / 2) + _cos(_rad(lat1)) * _cos(_rad(lat2)) * _sin2(dLon / 2);
  final double c = 2 * _atan2(_sqrt(a), _sqrt(1 - a));
  return r * c;
}

// Inline math helpers to avoid dart:math import conflicts with built_value.
double _rad(double deg) => deg * 3.141592653589793 / 180;
double _sin2(double x) => _sin(x) * _sin(x);
double _sin(double x) => _taylorSin(x);
double _cos(double x) => _taylorSin(x + 1.5707963267948966);
double _sqrt(double x) {
  if (x <= 0) return 0;
  double g = x / 2;
  for (int i = 0; i < 30; i++) {
    g = (g + x / g) / 2;
  }
  return g;
}

double _atan2(double y, double x) {
  if (x > 0) return _atan(y / x);
  if (x < 0 && y >= 0) return _atan(y / x) + 3.141592653589793;
  if (x < 0 && y < 0) return _atan(y / x) - 3.141592653589793;
  if (x == 0 && y > 0) return 1.5707963267948966;
  if (x == 0 && y < 0) return -1.5707963267948966;
  return 0;
}

double _atan(double x) {
  // Approximation via identity for large |x|
  if (x > 1) return 1.5707963267948966 - _atan(1 / x);
  if (x < -1) return -1.5707963267948966 - _atan(1 / x);
  // Taylor series (converges for |x| <= 1)
  double result = 0;
  for (int n = 0; n < 20; n++) {
    final int sign = n % 2 == 0 ? 1 : -1;
    final int exp = 2 * n + 1;
    result += sign * _pow(x, exp) / exp;
  }
  return result;
}

double _taylorSin(double x) {
  // Reduce to [-π, π]
  const double pi2 = 6.283185307179586;
  while (x > 3.141592653589793) {
    x -= pi2;
  }
  while (x < -3.141592653589793) {
    x += pi2;
  }
  double result = 0;
  double term = x;
  for (int n = 1; n < 15; n++) {
    result += term;
    term *= -x * x / ((2 * n) * (2 * n + 1));
  }
  return result;
}

double _pow(double base, int exp) {
  double result = 1;
  for (int i = 0; i < exp; i++) {
    result *= base;
  }
  return result;
}
