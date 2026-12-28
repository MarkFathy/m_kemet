// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'filter_candidates_usecase.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FilterCandidatesParams {

 CandidateSearchFilterEntity get filter; int get page; RequestCancellation? get cancellation;
/// Create a copy of FilterCandidatesParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilterCandidatesParamsCopyWith<FilterCandidatesParams> get copyWith => _$FilterCandidatesParamsCopyWithImpl<FilterCandidatesParams>(this as FilterCandidatesParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FilterCandidatesParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FilterCandidatesParams&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.cancellation, _this.cancellation) || other.cancellation == _this.cancellation));
}


@override
int get hashCode {
  final _this = this as FilterCandidatesParams;
  return Object.hash(runtimeType,_this.filter,_this.page,_this.cancellation);
}

@override
String toString() {
  final _this = this as FilterCandidatesParams;
  return 'FilterCandidatesParams(filter: ${_this.filter}, page: ${_this.page}, cancellation: ${_this.cancellation})';
}


}

/// @nodoc
abstract mixin class $FilterCandidatesParamsCopyWith<$Res>  {
  factory $FilterCandidatesParamsCopyWith(FilterCandidatesParams value, $Res Function(FilterCandidatesParams) _then) = _$FilterCandidatesParamsCopyWithImpl;
@useResult
$Res call({
 CandidateSearchFilterEntity filter, int page, RequestCancellation? cancellation
});


$CandidateSearchFilterEntityCopyWith<$Res> get filter;

}
/// @nodoc
class _$FilterCandidatesParamsCopyWithImpl<$Res>
    implements $FilterCandidatesParamsCopyWith<$Res> {
  _$FilterCandidatesParamsCopyWithImpl(this._self, this._then);

  final FilterCandidatesParams _self;
  final $Res Function(FilterCandidatesParams) _then;

/// Create a copy of FilterCandidatesParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filter = null,Object? page = null,Object? cancellation = freezed,}) {
  return _then(FilterCandidatesParams(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as CandidateSearchFilterEntity,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,cancellation: freezed == cancellation ? _self.cancellation : cancellation // ignore: cast_nullable_to_non_nullable
as RequestCancellation?,
  ));
}
/// Create a copy of FilterCandidatesParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateSearchFilterEntityCopyWith<$Res> get filter {
  
  return $CandidateSearchFilterEntityCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}


/// Adds pattern-matching-related methods to [FilterCandidatesParams].
extension FilterCandidatesParamsPatterns on FilterCandidatesParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FilterCandidatesParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FilterCandidatesParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FilterCandidatesParams value)  $default,){
final _that = this;
switch (_that) {
case _FilterCandidatesParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FilterCandidatesParams value)?  $default,){
final _that = this;
switch (_that) {
case _FilterCandidatesParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CandidateSearchFilterEntity filter,  int page,  RequestCancellation? cancellation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FilterCandidatesParams() when $default != null:
return $default(_that.filter,_that.page,_that.cancellation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CandidateSearchFilterEntity filter,  int page,  RequestCancellation? cancellation)  $default,) {final _that = this;
switch (_that) {
case _FilterCandidatesParams():
return $default(_that.filter,_that.page,_that.cancellation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CandidateSearchFilterEntity filter,  int page,  RequestCancellation? cancellation)?  $default,) {final _that = this;
switch (_that) {
case _FilterCandidatesParams() when $default != null:
return $default(_that.filter,_that.page,_that.cancellation);case _:
  return null;

}
}

}

/// @nodoc


class _FilterCandidatesParams implements FilterCandidatesParams {
  const _FilterCandidatesParams({required this.filter, this.page = 1, this.cancellation});
  

@override final  CandidateSearchFilterEntity filter;
@override@JsonKey() final  int page;
@override final  RequestCancellation? cancellation;

/// Create a copy of FilterCandidatesParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FilterCandidatesParamsCopyWith<_FilterCandidatesParams> get copyWith => __$FilterCandidatesParamsCopyWithImpl<_FilterCandidatesParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FilterCandidatesParams&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.page, page) || other.page == page)&&(identical(other.cancellation, cancellation) || other.cancellation == cancellation));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filter,page,cancellation);
}

@override
String toString() {
    return 'FilterCandidatesParams(filter: $filter, page: $page, cancellation: $cancellation)';
}


}

/// @nodoc
abstract mixin class _$FilterCandidatesParamsCopyWith<$Res> implements $FilterCandidatesParamsCopyWith<$Res> {
  factory _$FilterCandidatesParamsCopyWith(_FilterCandidatesParams value, $Res Function(_FilterCandidatesParams) _then) = __$FilterCandidatesParamsCopyWithImpl;
@override @useResult
$Res call({
 CandidateSearchFilterEntity filter, int page, RequestCancellation? cancellation
});


@override $CandidateSearchFilterEntityCopyWith<$Res> get filter;

}
/// @nodoc
class __$FilterCandidatesParamsCopyWithImpl<$Res>
    implements _$FilterCandidatesParamsCopyWith<$Res> {
  __$FilterCandidatesParamsCopyWithImpl(this._self, this._then);

  final _FilterCandidatesParams _self;
  final $Res Function(_FilterCandidatesParams) _then;

/// Create a copy of FilterCandidatesParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filter = null,Object? page = null,Object? cancellation = freezed,}) {
  return _then(_FilterCandidatesParams(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as CandidateSearchFilterEntity,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,cancellation: freezed == cancellation ? _self.cancellation : cancellation // ignore: cast_nullable_to_non_nullable
as RequestCancellation?,
  ));
}

/// Create a copy of FilterCandidatesParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateSearchFilterEntityCopyWith<$Res> get filter {
  
  return $CandidateSearchFilterEntityCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}

// dart format on
