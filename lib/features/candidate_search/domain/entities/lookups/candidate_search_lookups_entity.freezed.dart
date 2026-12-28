// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'candidate_search_lookups_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CandidateSearchLookupsEntity {

 List<CountryEntity> get topCountries; List<ProfessionEntity> get popularProfessions;
/// Create a copy of CandidateSearchLookupsEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CandidateSearchLookupsEntityCopyWith<CandidateSearchLookupsEntity> get copyWith => _$CandidateSearchLookupsEntityCopyWithImpl<CandidateSearchLookupsEntity>(this as CandidateSearchLookupsEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CandidateSearchLookupsEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CandidateSearchLookupsEntity&&const DeepCollectionEquality().equals(other.topCountries, _this.topCountries)&&const DeepCollectionEquality().equals(other.popularProfessions, _this.popularProfessions));
}


@override
int get hashCode {
  final _this = this as CandidateSearchLookupsEntity;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.topCountries),const DeepCollectionEquality().hash(_this.popularProfessions));
}

@override
String toString() {
  final _this = this as CandidateSearchLookupsEntity;
  return 'CandidateSearchLookupsEntity(topCountries: ${_this.topCountries}, popularProfessions: ${_this.popularProfessions})';
}


}

/// @nodoc
abstract mixin class $CandidateSearchLookupsEntityCopyWith<$Res>  {
  factory $CandidateSearchLookupsEntityCopyWith(CandidateSearchLookupsEntity value, $Res Function(CandidateSearchLookupsEntity) _then) = _$CandidateSearchLookupsEntityCopyWithImpl;
@useResult
$Res call({
 List<CountryEntity> topCountries, List<ProfessionEntity> popularProfessions
});




}
/// @nodoc
class _$CandidateSearchLookupsEntityCopyWithImpl<$Res>
    implements $CandidateSearchLookupsEntityCopyWith<$Res> {
  _$CandidateSearchLookupsEntityCopyWithImpl(this._self, this._then);

  final CandidateSearchLookupsEntity _self;
  final $Res Function(CandidateSearchLookupsEntity) _then;

/// Create a copy of CandidateSearchLookupsEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? topCountries = null,Object? popularProfessions = null,}) {
  return _then(CandidateSearchLookupsEntity(
topCountries: null == topCountries ? _self.topCountries : topCountries // ignore: cast_nullable_to_non_nullable
as List<CountryEntity>,popularProfessions: null == popularProfessions ? _self.popularProfessions : popularProfessions // ignore: cast_nullable_to_non_nullable
as List<ProfessionEntity>,
  ));
}

}


/// Adds pattern-matching-related methods to [CandidateSearchLookupsEntity].
extension CandidateSearchLookupsEntityPatterns on CandidateSearchLookupsEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CandidateSearchLookupsEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CandidateSearchLookupsEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CandidateSearchLookupsEntity value)  $default,){
final _that = this;
switch (_that) {
case _CandidateSearchLookupsEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CandidateSearchLookupsEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CandidateSearchLookupsEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CountryEntity> topCountries,  List<ProfessionEntity> popularProfessions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CandidateSearchLookupsEntity() when $default != null:
return $default(_that.topCountries,_that.popularProfessions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CountryEntity> topCountries,  List<ProfessionEntity> popularProfessions)  $default,) {final _that = this;
switch (_that) {
case _CandidateSearchLookupsEntity():
return $default(_that.topCountries,_that.popularProfessions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CountryEntity> topCountries,  List<ProfessionEntity> popularProfessions)?  $default,) {final _that = this;
switch (_that) {
case _CandidateSearchLookupsEntity() when $default != null:
return $default(_that.topCountries,_that.popularProfessions);case _:
  return null;

}
}

}

/// @nodoc


class _CandidateSearchLookupsEntity implements CandidateSearchLookupsEntity {
  const _CandidateSearchLookupsEntity({required  List<CountryEntity> topCountries, required  List<ProfessionEntity> popularProfessions}): _topCountries = topCountries,_popularProfessions = popularProfessions;
  

 final  List<CountryEntity> _topCountries;
@override List<CountryEntity> get topCountries {
  if (_topCountries is EqualUnmodifiableListView) return _topCountries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topCountries);
}

 final  List<ProfessionEntity> _popularProfessions;
@override List<ProfessionEntity> get popularProfessions {
  if (_popularProfessions is EqualUnmodifiableListView) return _popularProfessions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_popularProfessions);
}


/// Create a copy of CandidateSearchLookupsEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CandidateSearchLookupsEntityCopyWith<_CandidateSearchLookupsEntity> get copyWith => __$CandidateSearchLookupsEntityCopyWithImpl<_CandidateSearchLookupsEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CandidateSearchLookupsEntity&&const DeepCollectionEquality().equals(other.topCountries, _topCountries)&&const DeepCollectionEquality().equals(other.popularProfessions, _popularProfessions));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_topCountries),const DeepCollectionEquality().hash(_popularProfessions));
}

@override
String toString() {
    return 'CandidateSearchLookupsEntity(topCountries: $topCountries, popularProfessions: $popularProfessions)';
}


}

/// @nodoc
abstract mixin class _$CandidateSearchLookupsEntityCopyWith<$Res> implements $CandidateSearchLookupsEntityCopyWith<$Res> {
  factory _$CandidateSearchLookupsEntityCopyWith(_CandidateSearchLookupsEntity value, $Res Function(_CandidateSearchLookupsEntity) _then) = __$CandidateSearchLookupsEntityCopyWithImpl;
@override @useResult
$Res call({
 List<CountryEntity> topCountries, List<ProfessionEntity> popularProfessions
});




}
/// @nodoc
class __$CandidateSearchLookupsEntityCopyWithImpl<$Res>
    implements _$CandidateSearchLookupsEntityCopyWith<$Res> {
  __$CandidateSearchLookupsEntityCopyWithImpl(this._self, this._then);

  final _CandidateSearchLookupsEntity _self;
  final $Res Function(_CandidateSearchLookupsEntity) _then;

/// Create a copy of CandidateSearchLookupsEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? topCountries = null,Object? popularProfessions = null,}) {
  return _then(_CandidateSearchLookupsEntity(
topCountries: null == topCountries ? _self._topCountries : topCountries // ignore: cast_nullable_to_non_nullable
as List<CountryEntity>,popularProfessions: null == popularProfessions ? _self._popularProfessions : popularProfessions // ignore: cast_nullable_to_non_nullable
as List<ProfessionEntity>,
  ));
}


}

// dart format on
