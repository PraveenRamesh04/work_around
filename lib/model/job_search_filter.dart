import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

import 'serializers.dart';

part 'job_search_filter.g.dart';

abstract class JobSearchFilter
    implements Built<JobSearchFilter, JobSearchFilterBuilder> {
  factory JobSearchFilter([void Function(JobSearchFilterBuilder)? updates]) =
      _$JobSearchFilter;

  JobSearchFilter._();

  Map<String, dynamic>? toJson() {
    return serializers.serializeWith(JobSearchFilter.serializer, this)
        as Map<String, dynamic>?;
  }

  static JobSearchFilter? fromJson(Map<String, dynamic> json) {
    return serializers.deserializeWith(JobSearchFilter.serializer, json);
  }

  static Serializer<JobSearchFilter> get serializer =>
      _$jobSearchFilterSerializer;

  static void _initializeBuilder(JobSearchFilterBuilder b) {
    b.radiusKm = 10.0;
  }

  /// Search radius in kilometres. Defaults to 10.0.
  double get radiusKm;

  /// Optional free-text keyword (job title, skill, etc.)
  String? get keyword;

  /// Optional employment type filter, e.g. "FULLTIME", "PARTTIME", "CONTRACTOR"
  String? get employmentType;
}
