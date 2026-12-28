// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'job_seeker_lookups_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$JobSeekerLookupsEntity {

 List<ProfessionEntity> get professions; List<ExperienceLevelEntity> get experienceLevels; List<QualificationEntity> get qualifications; List<CountryEntity> get countries;
/// Create a copy of JobSeekerLookupsEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobSeekerLookupsEntityCopyWith<JobSeekerLookupsEntity> get copyWith => _$JobSeekerLookupsEntityCopyWithImpl<JobSeekerLookupsEntity>(this as JobSeekerLookupsEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as JobSeekerLookupsEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobSeekerLookupsEntity&&const DeepCollectionEquality().equals(other.professions, _this.professions)&&const DeepCollectionEquality().equals(other.experienceLevels, _this.experienceLevels)&&const DeepCollectionEquality().equals(other.qualifications, _this.qualifications)&&const DeepCollectionEquality().equals(other.countries, _this.countries));
}


@override
int get hashCode {
  final _this = this as JobSeekerLookupsEntity;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.professions),const DeepCollectionEquality().hash(_this.experienceLevels),const DeepCollectionEquality().hash(_this.qualifications),const DeepCollectionEquality().hash(_this.countries));
}

@override
String toString() {
  final _this = this as JobSeekerLookupsEntity;
  return 'JobSeekerLookupsEntity(professions: ${_this.professions}, experienceLevels: ${_this.experienceLevels}, qualifications: ${_this.qualifications}, countries: ${_this.countries})';
}


}

/// @nodoc
abstract mixin class $JobSeekerLookupsEntityCopyWith<$Res>  {
  factory $JobSeekerLookupsEntityCopyWith(JobSeekerLookupsEntity value, $Res Function(JobSeekerLookupsEntity) _then) = _$JobSeekerLookupsEntityCopyWithImpl;
@useResult
$Res call({
 List<ProfessionEntity> professions, List<ExperienceLevelEntity> experienceLevels, List<QualificationEntity> qualifications, List<CountryEntity> countries
});




}
/// @nodoc
class _$JobSeekerLookupsEntityCopyWithImpl<$Res>
    implements $JobSeekerLookupsEntityCopyWith<$Res> {
  _$JobSeekerLookupsEntityCopyWithImpl(this._self, this._then);

  final JobSeekerLookupsEntity _self;
  final $Res Function(JobSeekerLookupsEntity) _then;

/// Create a copy of JobSeekerLookupsEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? professions = null,Object? experienceLevels = null,Object? qualifications = null,Object? countries = null,}) {
  return _then(JobSeekerLookupsEntity(
professions: null == professions ? _self.professions : professions // ignore: cast_nullable_to_non_nullable
as List<ProfessionEntity>,experienceLevels: null == experienceLevels ? _self.experienceLevels : experienceLevels // ignore: cast_nullable_to_non_nullable
as List<ExperienceLevelEntity>,qualifications: null == qualifications ? _self.qualifications : qualifications // ignore: cast_nullable_to_non_nullable
as List<QualificationEntity>,countries: null == countries ? _self.countries : countries // ignore: cast_nullable_to_non_nullable
as List<CountryEntity>,
  ));
}

}


/// Adds pattern-matching-related methods to [JobSeekerLookupsEntity].
extension JobSeekerLookupsEntityPatterns on JobSeekerLookupsEntity {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JobSeekerLookupsEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JobSeekerLookupsEntity() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JobSeekerLookupsEntity value)  $default,){
final _that = this;
switch (_that) {
case _JobSeekerLookupsEntity():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JobSeekerLookupsEntity value)?  $default,){
final _that = this;
switch (_that) {
case _JobSeekerLookupsEntity() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ProfessionEntity> professions,  List<ExperienceLevelEntity> experienceLevels,  List<QualificationEntity> qualifications,  List<CountryEntity> countries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JobSeekerLookupsEntity() when $default != null:
return $default(_that.professions,_that.experienceLevels,_that.qualifications,_that.countries);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ProfessionEntity> professions,  List<ExperienceLevelEntity> experienceLevels,  List<QualificationEntity> qualifications,  List<CountryEntity> countries)  $default,) {final _that = this;
switch (_that) {
case _JobSeekerLookupsEntity():
return $default(_that.professions,_that.experienceLevels,_that.qualifications,_that.countries);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ProfessionEntity> professions,  List<ExperienceLevelEntity> experienceLevels,  List<QualificationEntity> qualifications,  List<CountryEntity> countries)?  $default,) {final _that = this;
switch (_that) {
case _JobSeekerLookupsEntity() when $default != null:
return $default(_that.professions,_that.experienceLevels,_that.qualifications,_that.countries);case _:
  return null;

}
}

}

/// @nodoc


class _JobSeekerLookupsEntity implements JobSeekerLookupsEntity {
  const _JobSeekerLookupsEntity({required  List<ProfessionEntity> professions, required  List<ExperienceLevelEntity> experienceLevels, required  List<QualificationEntity> qualifications, required  List<CountryEntity> countries}): _professions = professions,_experienceLevels = experienceLevels,_qualifications = qualifications,_countries = countries;
  

 final  List<ProfessionEntity> _professions;
@override List<ProfessionEntity> get professions {
  if (_professions is EqualUnmodifiableListView) return _professions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_professions);
}

 final  List<ExperienceLevelEntity> _experienceLevels;
@override List<ExperienceLevelEntity> get experienceLevels {
  if (_experienceLevels is EqualUnmodifiableListView) return _experienceLevels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_experienceLevels);
}

 final  List<QualificationEntity> _qualifications;
@override List<QualificationEntity> get qualifications {
  if (_qualifications is EqualUnmodifiableListView) return _qualifications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_qualifications);
}

 final  List<CountryEntity> _countries;
@override List<CountryEntity> get countries {
  if (_countries is EqualUnmodifiableListView) return _countries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_countries);
}


/// Create a copy of JobSeekerLookupsEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobSeekerLookupsEntityCopyWith<_JobSeekerLookupsEntity> get copyWith => __$JobSeekerLookupsEntityCopyWithImpl<_JobSeekerLookupsEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JobSeekerLookupsEntity&&const DeepCollectionEquality().equals(other.professions, _professions)&&const DeepCollectionEquality().equals(other.experienceLevels, _experienceLevels)&&const DeepCollectionEquality().equals(other.qualifications, _qualifications)&&const DeepCollectionEquality().equals(other.countries, _countries));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_professions),const DeepCollectionEquality().hash(_experienceLevels),const DeepCollectionEquality().hash(_qualifications),const DeepCollectionEquality().hash(_countries));
}

@override
String toString() {
    return 'JobSeekerLookupsEntity(professions: $professions, experienceLevels: $experienceLevels, qualifications: $qualifications, countries: $countries)';
}


}

/// @nodoc
abstract mixin class _$JobSeekerLookupsEntityCopyWith<$Res> implements $JobSeekerLookupsEntityCopyWith<$Res> {
  factory _$JobSeekerLookupsEntityCopyWith(_JobSeekerLookupsEntity value, $Res Function(_JobSeekerLookupsEntity) _then) = __$JobSeekerLookupsEntityCopyWithImpl;
@override @useResult
$Res call({
 List<ProfessionEntity> professions, List<ExperienceLevelEntity> experienceLevels, List<QualificationEntity> qualifications, List<CountryEntity> countries
});




}
/// @nodoc
class __$JobSeekerLookupsEntityCopyWithImpl<$Res>
    implements _$JobSeekerLookupsEntityCopyWith<$Res> {
  __$JobSeekerLookupsEntityCopyWithImpl(this._self, this._then);

  final _JobSeekerLookupsEntity _self;
  final $Res Function(_JobSeekerLookupsEntity) _then;

/// Create a copy of JobSeekerLookupsEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? professions = null,Object? experienceLevels = null,Object? qualifications = null,Object? countries = null,}) {
  return _then(_JobSeekerLookupsEntity(
professions: null == professions ? _self._professions : professions // ignore: cast_nullable_to_non_nullable
as List<ProfessionEntity>,experienceLevels: null == experienceLevels ? _self._experienceLevels : experienceLevels // ignore: cast_nullable_to_non_nullable
as List<ExperienceLevelEntity>,qualifications: null == qualifications ? _self._qualifications : qualifications // ignore: cast_nullable_to_non_nullable
as List<QualificationEntity>,countries: null == countries ? _self._countries : countries // ignore: cast_nullable_to_non_nullable
as List<CountryEntity>,
  ));
}


}

// dart format on
