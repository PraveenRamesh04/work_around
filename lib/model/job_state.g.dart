// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_state.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<JobState> _$jobStateSerializer = _$JobStateSerializer();

class _$JobStateSerializer implements StructuredSerializer<JobState> {
  @override
  final Iterable<Type> types = const [JobState, _$JobState];
  @override
  final String wireName = 'JobState';

  @override
  Iterable<Object?> serialize(Serializers serializers, JobState object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'jobs',
      serializers.serialize(object.jobs,
          specifiedType:
              const FullType(BuiltList, const [const FullType(Job)])),
      'locationPermissionDenied',
      serializers.serialize(object.locationPermissionDenied,
          specifiedType: const FullType(bool)),
    ];
    Object? value;
    value = object.selectedJob;
    if (value != null) {
      result
        ..add('selectedJob')
        ..add(serializers.serialize(value, specifiedType: const FullType(Job)));
    }
    value = object.filter;
    if (value != null) {
      result
        ..add('filter')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(JobSearchFilter)));
    }
    value = object.userLat;
    if (value != null) {
      result
        ..add('userLat')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(double)));
    }
    value = object.userLng;
    if (value != null) {
      result
        ..add('userLng')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(double)));
    }
    return result;
  }

  @override
  JobState deserialize(Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = JobStateBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'jobs':
          result.jobs.replace(serializers.deserialize(value,
                  specifiedType:
                      const FullType(BuiltList, const [const FullType(Job)]))!
              as BuiltList<Object?>);
          break;
        case 'selectedJob':
          result.selectedJob.replace(serializers.deserialize(value,
              specifiedType: const FullType(Job))! as Job);
          break;
        case 'filter':
          result.filter.replace(serializers.deserialize(value,
                  specifiedType: const FullType(JobSearchFilter))!
              as JobSearchFilter);
          break;
        case 'userLat':
          result.userLat = serializers.deserialize(value,
              specifiedType: const FullType(double)) as double?;
          break;
        case 'userLng':
          result.userLng = serializers.deserialize(value,
              specifiedType: const FullType(double)) as double?;
          break;
        case 'locationPermissionDenied':
          result.locationPermissionDenied = serializers.deserialize(value,
              specifiedType: const FullType(bool))! as bool;
          break;
      }
    }

    return result.build();
  }
}

class _$JobState extends JobState {
  @override
  final BuiltList<Job> jobs;
  @override
  final Job? selectedJob;
  @override
  final JobSearchFilter? filter;
  @override
  final double? userLat;
  @override
  final double? userLng;
  @override
  final bool locationPermissionDenied;

  factory _$JobState([void Function(JobStateBuilder)? updates]) =>
      (JobStateBuilder()..update(updates))._build();

  _$JobState._(
      {required this.jobs,
      this.selectedJob,
      this.filter,
      this.userLat,
      this.userLng,
      required this.locationPermissionDenied})
      : super._();
  @override
  JobState rebuild(void Function(JobStateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  JobStateBuilder toBuilder() => JobStateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is JobState &&
        jobs == other.jobs &&
        selectedJob == other.selectedJob &&
        filter == other.filter &&
        userLat == other.userLat &&
        userLng == other.userLng &&
        locationPermissionDenied == other.locationPermissionDenied;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, jobs.hashCode);
    _$hash = $jc(_$hash, selectedJob.hashCode);
    _$hash = $jc(_$hash, filter.hashCode);
    _$hash = $jc(_$hash, userLat.hashCode);
    _$hash = $jc(_$hash, userLng.hashCode);
    _$hash = $jc(_$hash, locationPermissionDenied.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'JobState')
          ..add('jobs', jobs)
          ..add('selectedJob', selectedJob)
          ..add('filter', filter)
          ..add('userLat', userLat)
          ..add('userLng', userLng)
          ..add('locationPermissionDenied', locationPermissionDenied))
        .toString();
  }
}

class JobStateBuilder implements Builder<JobState, JobStateBuilder> {
  _$JobState? _$v;

  ListBuilder<Job>? _jobs;
  ListBuilder<Job> get jobs => _$this._jobs ??= ListBuilder<Job>();
  set jobs(ListBuilder<Job>? jobs) => _$this._jobs = jobs;

  JobBuilder? _selectedJob;
  JobBuilder get selectedJob => _$this._selectedJob ??= JobBuilder();
  set selectedJob(JobBuilder? selectedJob) => _$this._selectedJob = selectedJob;

  JobSearchFilterBuilder? _filter;
  JobSearchFilterBuilder get filter =>
      _$this._filter ??= JobSearchFilterBuilder();
  set filter(JobSearchFilterBuilder? filter) => _$this._filter = filter;

  double? _userLat;
  double? get userLat => _$this._userLat;
  set userLat(double? userLat) => _$this._userLat = userLat;

  double? _userLng;
  double? get userLng => _$this._userLng;
  set userLng(double? userLng) => _$this._userLng = userLng;

  bool? _locationPermissionDenied;
  bool? get locationPermissionDenied => _$this._locationPermissionDenied;
  set locationPermissionDenied(bool? locationPermissionDenied) =>
      _$this._locationPermissionDenied = locationPermissionDenied;

  JobStateBuilder() {
    JobState._initializeBuilder(this);
  }

  JobStateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _jobs = $v.jobs.toBuilder();
      _selectedJob = $v.selectedJob?.toBuilder();
      _filter = $v.filter?.toBuilder();
      _userLat = $v.userLat;
      _userLng = $v.userLng;
      _locationPermissionDenied = $v.locationPermissionDenied;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(JobState other) {
    _$v = other as _$JobState;
  }

  @override
  void update(void Function(JobStateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  JobState build() => _build();

  _$JobState _build() {
    _$JobState _$result;
    try {
      _$result = _$v ??
          _$JobState._(
            jobs: jobs.build(),
            selectedJob: _selectedJob?.build(),
            filter: _filter?.build(),
            userLat: userLat,
            userLng: userLng,
            locationPermissionDenied: BuiltValueNullFieldError.checkNotNull(
                locationPermissionDenied,
                r'JobState',
                'locationPermissionDenied'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'jobs';
        jobs.build();
        _$failedField = 'selectedJob';
        _selectedJob?.build();
        _$failedField = 'filter';
        _filter?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'JobState', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
