// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<Job> _$jobSerializer = _$JobSerializer();

class _$JobSerializer implements StructuredSerializer<Job> {
  @override
  final Iterable<Type> types = const [Job, _$Job];
  @override
  final String wireName = 'Job';

  @override
  Iterable<Object?> serialize(Serializers serializers, Job object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(String)),
      'title',
      serializers.serialize(object.title,
          specifiedType: const FullType(String)),
      'company',
      serializers.serialize(object.company,
          specifiedType: const FullType(String)),
      'location',
      serializers.serialize(object.location,
          specifiedType: const FullType(String)),
      'latitude',
      serializers.serialize(object.latitude,
          specifiedType: const FullType(double)),
      'longitude',
      serializers.serialize(object.longitude,
          specifiedType: const FullType(double)),
      'sourceUrl',
      serializers.serialize(object.sourceUrl,
          specifiedType: const FullType(String)),
      'tags',
      serializers.serialize(object.tags,
          specifiedType:
              const FullType(BuiltList, const [const FullType(String)])),
    ];
    Object? value;
    value = object.description;
    if (value != null) {
      result
        ..add('description')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.distanceKm;
    if (value != null) {
      result
        ..add('distanceKm')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(double)));
    }
    value = object.employmentType;
    if (value != null) {
      result
        ..add('employmentType')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.postedAt;
    if (value != null) {
      result
        ..add('postedAt')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    return result;
  }

  @override
  Job deserialize(Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = JobBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'title':
          result.title = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'company':
          result.company = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'description':
          result.description = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'location':
          result.location = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'latitude':
          result.latitude = serializers.deserialize(value,
              specifiedType: const FullType(double))! as double;
          break;
        case 'longitude':
          result.longitude = serializers.deserialize(value,
              specifiedType: const FullType(double))! as double;
          break;
        case 'distanceKm':
          result.distanceKm = serializers.deserialize(value,
              specifiedType: const FullType(double)) as double?;
          break;
        case 'sourceUrl':
          result.sourceUrl = serializers.deserialize(value,
              specifiedType: const FullType(String))! as String;
          break;
        case 'employmentType':
          result.employmentType = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'postedAt':
          result.postedAt = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'tags':
          result.tags.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      BuiltList, const [const FullType(String)]))!
              as BuiltList<Object?>);
          break;
      }
    }

    return result.build();
  }
}

class _$Job extends Job {
  @override
  final String id;
  @override
  final String title;
  @override
  final String company;
  @override
  final String? description;
  @override
  final String location;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final double? distanceKm;
  @override
  final String sourceUrl;
  @override
  final String? employmentType;
  @override
  final String? postedAt;
  @override
  final BuiltList<String> tags;

  factory _$Job([void Function(JobBuilder)? updates]) =>
      (JobBuilder()..update(updates))._build();

  _$Job._(
      {required this.id,
      required this.title,
      required this.company,
      this.description,
      required this.location,
      required this.latitude,
      required this.longitude,
      this.distanceKm,
      required this.sourceUrl,
      this.employmentType,
      this.postedAt,
      required this.tags})
      : super._();
  @override
  Job rebuild(void Function(JobBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  JobBuilder toBuilder() => JobBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Job &&
        id == other.id &&
        title == other.title &&
        company == other.company &&
        description == other.description &&
        location == other.location &&
        latitude == other.latitude &&
        longitude == other.longitude &&
        distanceKm == other.distanceKm &&
        sourceUrl == other.sourceUrl &&
        employmentType == other.employmentType &&
        postedAt == other.postedAt &&
        tags == other.tags;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, company.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, location.hashCode);
    _$hash = $jc(_$hash, latitude.hashCode);
    _$hash = $jc(_$hash, longitude.hashCode);
    _$hash = $jc(_$hash, distanceKm.hashCode);
    _$hash = $jc(_$hash, sourceUrl.hashCode);
    _$hash = $jc(_$hash, employmentType.hashCode);
    _$hash = $jc(_$hash, postedAt.hashCode);
    _$hash = $jc(_$hash, tags.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Job')
          ..add('id', id)
          ..add('title', title)
          ..add('company', company)
          ..add('description', description)
          ..add('location', location)
          ..add('latitude', latitude)
          ..add('longitude', longitude)
          ..add('distanceKm', distanceKm)
          ..add('sourceUrl', sourceUrl)
          ..add('employmentType', employmentType)
          ..add('postedAt', postedAt)
          ..add('tags', tags))
        .toString();
  }
}

class JobBuilder implements Builder<Job, JobBuilder> {
  _$Job? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _company;
  String? get company => _$this._company;
  set company(String? company) => _$this._company = company;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  String? _location;
  String? get location => _$this._location;
  set location(String? location) => _$this._location = location;

  double? _latitude;
  double? get latitude => _$this._latitude;
  set latitude(double? latitude) => _$this._latitude = latitude;

  double? _longitude;
  double? get longitude => _$this._longitude;
  set longitude(double? longitude) => _$this._longitude = longitude;

  double? _distanceKm;
  double? get distanceKm => _$this._distanceKm;
  set distanceKm(double? distanceKm) => _$this._distanceKm = distanceKm;

  String? _sourceUrl;
  String? get sourceUrl => _$this._sourceUrl;
  set sourceUrl(String? sourceUrl) => _$this._sourceUrl = sourceUrl;

  String? _employmentType;
  String? get employmentType => _$this._employmentType;
  set employmentType(String? employmentType) =>
      _$this._employmentType = employmentType;

  String? _postedAt;
  String? get postedAt => _$this._postedAt;
  set postedAt(String? postedAt) => _$this._postedAt = postedAt;

  ListBuilder<String>? _tags;
  ListBuilder<String> get tags => _$this._tags ??= ListBuilder<String>();
  set tags(ListBuilder<String>? tags) => _$this._tags = tags;

  JobBuilder() {
    Job._initializeBuilder(this);
  }

  JobBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _title = $v.title;
      _company = $v.company;
      _description = $v.description;
      _location = $v.location;
      _latitude = $v.latitude;
      _longitude = $v.longitude;
      _distanceKm = $v.distanceKm;
      _sourceUrl = $v.sourceUrl;
      _employmentType = $v.employmentType;
      _postedAt = $v.postedAt;
      _tags = $v.tags.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Job other) {
    _$v = other as _$Job;
  }

  @override
  void update(void Function(JobBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Job build() => _build();

  _$Job _build() {
    _$Job _$result;
    try {
      _$result = _$v ??
          _$Job._(
            id: BuiltValueNullFieldError.checkNotNull(id, r'Job', 'id'),
            title:
                BuiltValueNullFieldError.checkNotNull(title, r'Job', 'title'),
            company: BuiltValueNullFieldError.checkNotNull(
                company, r'Job', 'company'),
            description: description,
            location: BuiltValueNullFieldError.checkNotNull(
                location, r'Job', 'location'),
            latitude: BuiltValueNullFieldError.checkNotNull(
                latitude, r'Job', 'latitude'),
            longitude: BuiltValueNullFieldError.checkNotNull(
                longitude, r'Job', 'longitude'),
            distanceKm: distanceKm,
            sourceUrl: BuiltValueNullFieldError.checkNotNull(
                sourceUrl, r'Job', 'sourceUrl'),
            employmentType: employmentType,
            postedAt: postedAt,
            tags: tags.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'tags';
        tags.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'Job', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
