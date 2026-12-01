// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_search_filter.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<JobSearchFilter> _$jobSearchFilterSerializer =
    _$JobSearchFilterSerializer();

class _$JobSearchFilterSerializer
    implements StructuredSerializer<JobSearchFilter> {
  @override
  final Iterable<Type> types = const [JobSearchFilter, _$JobSearchFilter];
  @override
  final String wireName = 'JobSearchFilter';

  @override
  Iterable<Object?> serialize(Serializers serializers, JobSearchFilter object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'radiusKm',
      serializers.serialize(object.radiusKm,
          specifiedType: const FullType(double)),
    ];
    Object? value;
    value = object.keyword;
    if (value != null) {
      result
        ..add('keyword')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.employmentType;
    if (value != null) {
      result
        ..add('employmentType')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  JobSearchFilter deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = JobSearchFilterBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'radiusKm':
          result.radiusKm = serializers.deserialize(value,
              specifiedType: const FullType(double))! as double;
          break;
        case 'keyword':
          result.keyword = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'employmentType':
          result.employmentType = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$JobSearchFilter extends JobSearchFilter {
  @override
  final double radiusKm;
  @override
  final String? keyword;
  @override
  final String? employmentType;

  factory _$JobSearchFilter([void Function(JobSearchFilterBuilder)? updates]) =>
      (JobSearchFilterBuilder()..update(updates))._build();

  _$JobSearchFilter._(
      {required this.radiusKm, this.keyword, this.employmentType})
      : super._();
  @override
  JobSearchFilter rebuild(void Function(JobSearchFilterBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  JobSearchFilterBuilder toBuilder() => JobSearchFilterBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is JobSearchFilter &&
        radiusKm == other.radiusKm &&
        keyword == other.keyword &&
        employmentType == other.employmentType;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, radiusKm.hashCode);
    _$hash = $jc(_$hash, keyword.hashCode);
    _$hash = $jc(_$hash, employmentType.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'JobSearchFilter')
          ..add('radiusKm', radiusKm)
          ..add('keyword', keyword)
          ..add('employmentType', employmentType))
        .toString();
  }
}

class JobSearchFilterBuilder
    implements Builder<JobSearchFilter, JobSearchFilterBuilder> {
  _$JobSearchFilter? _$v;

  double? _radiusKm;
  double? get radiusKm => _$this._radiusKm;
  set radiusKm(double? radiusKm) => _$this._radiusKm = radiusKm;

  String? _keyword;
  String? get keyword => _$this._keyword;
  set keyword(String? keyword) => _$this._keyword = keyword;

  String? _employmentType;
  String? get employmentType => _$this._employmentType;
  set employmentType(String? employmentType) =>
      _$this._employmentType = employmentType;

  JobSearchFilterBuilder() {
    JobSearchFilter._initializeBuilder(this);
  }

  JobSearchFilterBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _radiusKm = $v.radiusKm;
      _keyword = $v.keyword;
      _employmentType = $v.employmentType;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(JobSearchFilter other) {
    _$v = other as _$JobSearchFilter;
  }

  @override
  void update(void Function(JobSearchFilterBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  JobSearchFilter build() => _build();

  _$JobSearchFilter _build() {
    final _$result = _$v ??
        _$JobSearchFilter._(
          radiusKm: BuiltValueNullFieldError.checkNotNull(
              radiusKm, r'JobSearchFilter', 'radiusKm'),
          keyword: keyword,
          employmentType: employmentType,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
