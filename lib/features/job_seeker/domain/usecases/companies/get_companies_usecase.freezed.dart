// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_companies_usecase.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GetCompaniesParams {

 int get page; int get perPage; RequestCancellation? get cancellation;
/// Create a copy of GetCompaniesParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetCompaniesParamsCopyWith<GetCompaniesParams> get copyWith => _$GetCompaniesParamsCopyWithImpl<GetCompaniesParams>(this as GetCompaniesParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GetCompaniesParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetCompaniesParams&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.perPage, _this.perPage) || other.perPage == _this.perPage)&&(identical(other.cancellation, _this.cancellation) || other.cancellation == _this.cancellation));
}


@override
int get hashCode {
  final _this = this as GetCompaniesParams;
  return Object.hash(runtimeType,_this.page,_this.perPage,_this.cancellation);
}

@override
String toString() {
  final _this = this as GetCompaniesParams;
  return 'GetCompaniesParams(page: ${_this.page}, perPage: ${_this.perPage}, cancellation: ${_this.cancellation})';
}


}

/// @nodoc
abstract mixin class $GetCompaniesParamsCopyWith<$Res>  {
  factory $GetCompaniesParamsCopyWith(GetCompaniesParams value, $Res Function(GetCompaniesParams) _then) = _$GetCompaniesParamsCopyWithImpl;
@useResult
$Res call({
 int page, int perPage, RequestCancellation? cancellation
});




}
/// @nodoc
class _$GetCompaniesParamsCopyWithImpl<$Res>
    implements $GetCompaniesParamsCopyWith<$Res> {
  _$GetCompaniesParamsCopyWithImpl(this._self, this._then);

  final GetCompaniesParams _self;
  final $Res Function(GetCompaniesParams) _then;

/// Create a copy of GetCompaniesParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? page = null,Object? perPage = null,Object? cancellation = freezed,}) {
  return _then(GetCompaniesParams(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,cancellation: freezed == cancellation ? _self.cancellation : cancellation // ignore: cast_nullable_to_non_nullable
as RequestCancellation?,
  ));
}

}


/// Adds pattern-matching-related methods to [GetCompaniesParams].
extension GetCompaniesParamsPatterns on GetCompaniesParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetCompaniesParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetCompaniesParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetCompaniesParams value)  $default,){
final _that = this;
switch (_that) {
case _GetCompaniesParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetCompaniesParams value)?  $default,){
final _that = this;
switch (_that) {
case _GetCompaniesParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int page,  int perPage,  RequestCancellation? cancellation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetCompaniesParams() when $default != null:
return $default(_that.page,_that.perPage,_that.cancellation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int page,  int perPage,  RequestCancellation? cancellation)  $default,) {final _that = this;
switch (_that) {
case _GetCompaniesParams():
return $default(_that.page,_that.perPage,_that.cancellation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int page,  int perPage,  RequestCancellation? cancellation)?  $default,) {final _that = this;
switch (_that) {
case _GetCompaniesParams() when $default != null:
return $default(_that.page,_that.perPage,_that.cancellation);case _:
  return null;

}
}

}

/// @nodoc


class _GetCompaniesParams implements GetCompaniesParams {
  const _GetCompaniesParams({this.page = 1, this.perPage = 10, this.cancellation});
  

@override@JsonKey() final  int page;
@override@JsonKey() final  int perPage;
@override final  RequestCancellation? cancellation;

/// Create a copy of GetCompaniesParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetCompaniesParamsCopyWith<_GetCompaniesParams> get copyWith => __$GetCompaniesParamsCopyWithImpl<_GetCompaniesParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetCompaniesParams&&(identical(other.page, page) || other.page == page)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&(identical(other.cancellation, cancellation) || other.cancellation == cancellation));
}


@override
int get hashCode {
    return Object.hash(runtimeType,page,perPage,cancellation);
}

@override
String toString() {
    return 'GetCompaniesParams(page: $page, perPage: $perPage, cancellation: $cancellation)';
}


}

/// @nodoc
abstract mixin class _$GetCompaniesParamsCopyWith<$Res> implements $GetCompaniesParamsCopyWith<$Res> {
  factory _$GetCompaniesParamsCopyWith(_GetCompaniesParams value, $Res Function(_GetCompaniesParams) _then) = __$GetCompaniesParamsCopyWithImpl;
@override @useResult
$Res call({
 int page, int perPage, RequestCancellation? cancellation
});




}
/// @nodoc
class __$GetCompaniesParamsCopyWithImpl<$Res>
    implements _$GetCompaniesParamsCopyWith<$Res> {
  __$GetCompaniesParamsCopyWithImpl(this._self, this._then);

  final _GetCompaniesParams _self;
  final $Res Function(_GetCompaniesParams) _then;

/// Create a copy of GetCompaniesParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? page = null,Object? perPage = null,Object? cancellation = freezed,}) {
  return _then(_GetCompaniesParams(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,cancellation: freezed == cancellation ? _self.cancellation : cancellation // ignore: cast_nullable_to_non_nullable
as RequestCancellation?,
  ));
}


}

// dart format on
