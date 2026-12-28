// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_candidates_usecase.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SearchCandidatesParams {

 String get query; int get page; RequestCancellation? get cancellation;
/// Create a copy of SearchCandidatesParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchCandidatesParamsCopyWith<SearchCandidatesParams> get copyWith => _$SearchCandidatesParamsCopyWithImpl<SearchCandidatesParams>(this as SearchCandidatesParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SearchCandidatesParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchCandidatesParams&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.cancellation, _this.cancellation) || other.cancellation == _this.cancellation));
}


@override
int get hashCode {
  final _this = this as SearchCandidatesParams;
  return Object.hash(runtimeType,_this.query,_this.page,_this.cancellation);
}

@override
String toString() {
  final _this = this as SearchCandidatesParams;
  return 'SearchCandidatesParams(query: ${_this.query}, page: ${_this.page}, cancellation: ${_this.cancellation})';
}


}

/// @nodoc
abstract mixin class $SearchCandidatesParamsCopyWith<$Res>  {
  factory $SearchCandidatesParamsCopyWith(SearchCandidatesParams value, $Res Function(SearchCandidatesParams) _then) = _$SearchCandidatesParamsCopyWithImpl;
@useResult
$Res call({
 String query, int page, RequestCancellation? cancellation
});




}
/// @nodoc
class _$SearchCandidatesParamsCopyWithImpl<$Res>
    implements $SearchCandidatesParamsCopyWith<$Res> {
  _$SearchCandidatesParamsCopyWithImpl(this._self, this._then);

  final SearchCandidatesParams _self;
  final $Res Function(SearchCandidatesParams) _then;

/// Create a copy of SearchCandidatesParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? page = null,Object? cancellation = freezed,}) {
  return _then(SearchCandidatesParams(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,cancellation: freezed == cancellation ? _self.cancellation : cancellation // ignore: cast_nullable_to_non_nullable
as RequestCancellation?,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchCandidatesParams].
extension SearchCandidatesParamsPatterns on SearchCandidatesParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchCandidatesParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchCandidatesParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchCandidatesParams value)  $default,){
final _that = this;
switch (_that) {
case _SearchCandidatesParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchCandidatesParams value)?  $default,){
final _that = this;
switch (_that) {
case _SearchCandidatesParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String query,  int page,  RequestCancellation? cancellation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchCandidatesParams() when $default != null:
return $default(_that.query,_that.page,_that.cancellation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String query,  int page,  RequestCancellation? cancellation)  $default,) {final _that = this;
switch (_that) {
case _SearchCandidatesParams():
return $default(_that.query,_that.page,_that.cancellation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String query,  int page,  RequestCancellation? cancellation)?  $default,) {final _that = this;
switch (_that) {
case _SearchCandidatesParams() when $default != null:
return $default(_that.query,_that.page,_that.cancellation);case _:
  return null;

}
}

}

/// @nodoc


class _SearchCandidatesParams implements SearchCandidatesParams {
  const _SearchCandidatesParams({required this.query, this.page = 1, this.cancellation});
  

@override final  String query;
@override@JsonKey() final  int page;
@override final  RequestCancellation? cancellation;

/// Create a copy of SearchCandidatesParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchCandidatesParamsCopyWith<_SearchCandidatesParams> get copyWith => __$SearchCandidatesParamsCopyWithImpl<_SearchCandidatesParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchCandidatesParams&&(identical(other.query, query) || other.query == query)&&(identical(other.page, page) || other.page == page)&&(identical(other.cancellation, cancellation) || other.cancellation == cancellation));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,page,cancellation);
}

@override
String toString() {
    return 'SearchCandidatesParams(query: $query, page: $page, cancellation: $cancellation)';
}


}

/// @nodoc
abstract mixin class _$SearchCandidatesParamsCopyWith<$Res> implements $SearchCandidatesParamsCopyWith<$Res> {
  factory _$SearchCandidatesParamsCopyWith(_SearchCandidatesParams value, $Res Function(_SearchCandidatesParams) _then) = __$SearchCandidatesParamsCopyWithImpl;
@override @useResult
$Res call({
 String query, int page, RequestCancellation? cancellation
});




}
/// @nodoc
class __$SearchCandidatesParamsCopyWithImpl<$Res>
    implements _$SearchCandidatesParamsCopyWith<$Res> {
  __$SearchCandidatesParamsCopyWithImpl(this._self, this._then);

  final _SearchCandidatesParams _self;
  final $Res Function(_SearchCandidatesParams) _then;

/// Create a copy of SearchCandidatesParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? page = null,Object? cancellation = freezed,}) {
  return _then(_SearchCandidatesParams(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,cancellation: freezed == cancellation ? _self.cancellation : cancellation // ignore: cast_nullable_to_non_nullable
as RequestCancellation?,
  ));
}


}

// dart format on
