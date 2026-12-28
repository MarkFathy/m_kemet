// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'apply_to_company_usecase.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ApplyToCompanyParams {

 int get companyId; String? get notes;
/// Create a copy of ApplyToCompanyParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApplyToCompanyParamsCopyWith<ApplyToCompanyParams> get copyWith => _$ApplyToCompanyParamsCopyWithImpl<ApplyToCompanyParams>(this as ApplyToCompanyParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ApplyToCompanyParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplyToCompanyParams&&(identical(other.companyId, _this.companyId) || other.companyId == _this.companyId)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}


@override
int get hashCode {
  final _this = this as ApplyToCompanyParams;
  return Object.hash(runtimeType,_this.companyId,_this.notes);
}

@override
String toString() {
  final _this = this as ApplyToCompanyParams;
  return 'ApplyToCompanyParams(companyId: ${_this.companyId}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $ApplyToCompanyParamsCopyWith<$Res>  {
  factory $ApplyToCompanyParamsCopyWith(ApplyToCompanyParams value, $Res Function(ApplyToCompanyParams) _then) = _$ApplyToCompanyParamsCopyWithImpl;
@useResult
$Res call({
 int companyId, String? notes
});




}
/// @nodoc
class _$ApplyToCompanyParamsCopyWithImpl<$Res>
    implements $ApplyToCompanyParamsCopyWith<$Res> {
  _$ApplyToCompanyParamsCopyWithImpl(this._self, this._then);

  final ApplyToCompanyParams _self;
  final $Res Function(ApplyToCompanyParams) _then;

/// Create a copy of ApplyToCompanyParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? companyId = null,Object? notes = freezed,}) {
  return _then(ApplyToCompanyParams(
companyId: null == companyId ? _self.companyId : companyId // ignore: cast_nullable_to_non_nullable
as int,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ApplyToCompanyParams].
extension ApplyToCompanyParamsPatterns on ApplyToCompanyParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApplyToCompanyParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApplyToCompanyParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApplyToCompanyParams value)  $default,){
final _that = this;
switch (_that) {
case _ApplyToCompanyParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApplyToCompanyParams value)?  $default,){
final _that = this;
switch (_that) {
case _ApplyToCompanyParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int companyId,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApplyToCompanyParams() when $default != null:
return $default(_that.companyId,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int companyId,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _ApplyToCompanyParams():
return $default(_that.companyId,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int companyId,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _ApplyToCompanyParams() when $default != null:
return $default(_that.companyId,_that.notes);case _:
  return null;

}
}

}

/// @nodoc


class _ApplyToCompanyParams implements ApplyToCompanyParams {
  const _ApplyToCompanyParams({required this.companyId, this.notes});
  

@override final  int companyId;
@override final  String? notes;

/// Create a copy of ApplyToCompanyParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApplyToCompanyParamsCopyWith<_ApplyToCompanyParams> get copyWith => __$ApplyToCompanyParamsCopyWithImpl<_ApplyToCompanyParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApplyToCompanyParams&&(identical(other.companyId, companyId) || other.companyId == companyId)&&(identical(other.notes, notes) || other.notes == notes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,companyId,notes);
}

@override
String toString() {
    return 'ApplyToCompanyParams(companyId: $companyId, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$ApplyToCompanyParamsCopyWith<$Res> implements $ApplyToCompanyParamsCopyWith<$Res> {
  factory _$ApplyToCompanyParamsCopyWith(_ApplyToCompanyParams value, $Res Function(_ApplyToCompanyParams) _then) = __$ApplyToCompanyParamsCopyWithImpl;
@override @useResult
$Res call({
 int companyId, String? notes
});




}
/// @nodoc
class __$ApplyToCompanyParamsCopyWithImpl<$Res>
    implements _$ApplyToCompanyParamsCopyWith<$Res> {
  __$ApplyToCompanyParamsCopyWithImpl(this._self, this._then);

  final _ApplyToCompanyParams _self;
  final $Res Function(_ApplyToCompanyParams) _then;

/// Create a copy of ApplyToCompanyParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? companyId = null,Object? notes = freezed,}) {
  return _then(_ApplyToCompanyParams(
companyId: null == companyId ? _self.companyId : companyId // ignore: cast_nullable_to_non_nullable
as int,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
