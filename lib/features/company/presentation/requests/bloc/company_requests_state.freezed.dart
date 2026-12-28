// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'company_requests_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CompanyRequestsState {

 CompanyRequestsStatus get status; List<CompanyContactRequestEntity> get requests; CompanyFailure? get failure;
/// Create a copy of CompanyRequestsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompanyRequestsStateCopyWith<CompanyRequestsState> get copyWith => _$CompanyRequestsStateCopyWithImpl<CompanyRequestsState>(this as CompanyRequestsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CompanyRequestsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompanyRequestsState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.requests, _this.requests)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as CompanyRequestsState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.requests),_this.failure);
}

@override
String toString() {
  final _this = this as CompanyRequestsState;
  return 'CompanyRequestsState(status: ${_this.status}, requests: ${_this.requests}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $CompanyRequestsStateCopyWith<$Res>  {
  factory $CompanyRequestsStateCopyWith(CompanyRequestsState value, $Res Function(CompanyRequestsState) _then) = _$CompanyRequestsStateCopyWithImpl;
@useResult
$Res call({
 CompanyRequestsStatus status, List<CompanyContactRequestEntity> requests, CompanyFailure? failure
});


$CompanyFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$CompanyRequestsStateCopyWithImpl<$Res>
    implements $CompanyRequestsStateCopyWith<$Res> {
  _$CompanyRequestsStateCopyWithImpl(this._self, this._then);

  final CompanyRequestsState _self;
  final $Res Function(CompanyRequestsState) _then;

/// Create a copy of CompanyRequestsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? requests = null,Object? failure = freezed,}) {
  return _then(CompanyRequestsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CompanyRequestsStatus,requests: null == requests ? _self.requests : requests // ignore: cast_nullable_to_non_nullable
as List<CompanyContactRequestEntity>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as CompanyFailure?,
  ));
}
/// Create a copy of CompanyRequestsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CompanyFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $CompanyFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}


/// Adds pattern-matching-related methods to [CompanyRequestsState].
extension CompanyRequestsStatePatterns on CompanyRequestsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CompanyRequestsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CompanyRequestsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CompanyRequestsState value)  $default,){
final _that = this;
switch (_that) {
case _CompanyRequestsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CompanyRequestsState value)?  $default,){
final _that = this;
switch (_that) {
case _CompanyRequestsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CompanyRequestsStatus status,  List<CompanyContactRequestEntity> requests,  CompanyFailure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CompanyRequestsState() when $default != null:
return $default(_that.status,_that.requests,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CompanyRequestsStatus status,  List<CompanyContactRequestEntity> requests,  CompanyFailure? failure)  $default,) {final _that = this;
switch (_that) {
case _CompanyRequestsState():
return $default(_that.status,_that.requests,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CompanyRequestsStatus status,  List<CompanyContactRequestEntity> requests,  CompanyFailure? failure)?  $default,) {final _that = this;
switch (_that) {
case _CompanyRequestsState() when $default != null:
return $default(_that.status,_that.requests,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _CompanyRequestsState implements CompanyRequestsState {
  const _CompanyRequestsState({this.status = CompanyRequestsStatus.initial,  List<CompanyContactRequestEntity> requests = const <CompanyContactRequestEntity>[], this.failure}): _requests = requests;
  

@override@JsonKey() final  CompanyRequestsStatus status;
 final  List<CompanyContactRequestEntity> _requests;
@override@JsonKey() List<CompanyContactRequestEntity> get requests {
  if (_requests is EqualUnmodifiableListView) return _requests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requests);
}

@override final  CompanyFailure? failure;

/// Create a copy of CompanyRequestsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompanyRequestsStateCopyWith<_CompanyRequestsState> get copyWith => __$CompanyRequestsStateCopyWithImpl<_CompanyRequestsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompanyRequestsState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.requests, _requests)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_requests),failure);
}

@override
String toString() {
    return 'CompanyRequestsState(status: $status, requests: $requests, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$CompanyRequestsStateCopyWith<$Res> implements $CompanyRequestsStateCopyWith<$Res> {
  factory _$CompanyRequestsStateCopyWith(_CompanyRequestsState value, $Res Function(_CompanyRequestsState) _then) = __$CompanyRequestsStateCopyWithImpl;
@override @useResult
$Res call({
 CompanyRequestsStatus status, List<CompanyContactRequestEntity> requests, CompanyFailure? failure
});


@override $CompanyFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$CompanyRequestsStateCopyWithImpl<$Res>
    implements _$CompanyRequestsStateCopyWith<$Res> {
  __$CompanyRequestsStateCopyWithImpl(this._self, this._then);

  final _CompanyRequestsState _self;
  final $Res Function(_CompanyRequestsState) _then;

/// Create a copy of CompanyRequestsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? requests = null,Object? failure = freezed,}) {
  return _then(_CompanyRequestsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CompanyRequestsStatus,requests: null == requests ? _self._requests : requests // ignore: cast_nullable_to_non_nullable
as List<CompanyContactRequestEntity>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as CompanyFailure?,
  ));
}

/// Create a copy of CompanyRequestsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CompanyFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $CompanyFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
