import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

import 'job.dart';
import 'job_search_filter.dart';
import 'serializers.dart';

part 'job_state.g.dart';

/// Immutable domain state for the job feature.
///
/// Transient UI state (isLoading, lastError) lives on [JobViewModel] as
/// [ValueNotifier]s and is intentionally excluded here.
abstract class JobState implements Built<JobState, JobStateBuilder> {
  factory JobState([void Function(JobStateBuilder)? updates]) = _$JobState;

  JobState._();

  Map<String, dynamic>? toJson() {
    return serializers.serializeWith(JobState.serializer, this)
        as Map<String, dynamic>?;
  }

  static JobState? fromJson(Map<String, dynamic> json) {
    return serializers.deserializeWith(JobState.serializer, json);
  }

  static Serializer<JobState> get serializer => _$jobStateSerializer;

  static void _initializeBuilder(JobStateBuilder b) {
    b.jobs = ListBuilder<Job>();
    b.locationPermissionDenied = false;
  }

  /// Fetched and distance-sorted job listings.
  BuiltList<Job> get jobs;

  /// The job currently selected for detail view. Null when no selection.
  Job? get selectedJob;

  /// Active search filter. Null means use defaults (10 km, no keyword).
  JobSearchFilter? get filter;

  /// User's current latitude from GPS.
  double? get userLat;

  /// User's current longitude from GPS.
  double? get userLng;

  /// True when the user has denied location permission.
  bool get locationPermissionDenied;
}
