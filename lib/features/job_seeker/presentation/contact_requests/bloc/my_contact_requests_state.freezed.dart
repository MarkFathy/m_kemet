// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_contact_requests_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MyContactRequestsState {

 MyContactRequestsStatus get status; List<ContactRequestEntity> get requests; JobSeekerFailure? get failure;
/// Create a copy of MyContactRequestsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyContactRequestsStateCopyWith<MyContactRequestsState> get copyWith => _$MyContactRequestsStateCopyWithImpl<MyContactRequestsState>(this as MyContactRequestsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MyContactRequestsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyContactRequestsState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.requests, _this.requests)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as MyContactRequestsState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.requests),_this.failure);
}

@override
String toString() {
  final _this = this as MyContactRequestsState;
  return 'MyContactRequestsState(status: ${_this.status}, requests: ${_this.requests}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $MyContactRequestsStateCopyWith<$Res>  {
  factory $MyContactRequestsStateCopyWith(MyContactRequestsState value, $Res Function(MyContactRequestsState) _then) = _$MyContactRequestsStateCopyWithImpl;
@useResult
$Res call({
 MyContactRequestsStatus status, List<ContactRequestEntity> requests, JobSeekerFailure? failure
});


$JobSeekerFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$MyContactRequestsStateCopyWithImpl<$Res>
    implements $MyContactRequestsStateCopyWith<$Res> {
  _$MyContactRequestsStateCopyWithImpl(this._self, this._then);

  final MyContactRequestsState _self;
  final $Res Function(MyContactRequestsState) _then;

/// Create a copy of MyContactRequestsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? requests = null,Object? failure = freezed,}) {
  return _then(MyContactRequestsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MyContactRequestsStatus,requests: null == requests ? _self.requests : requests // ignore: cast_nullable_to_non_nullable
as List<ContactRequestEntity>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as JobSeekerFailure?,
  ));
}
/// Create a copy of MyContactRequestsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JobSeekerFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $JobSeekerFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}


/// Adds pattern-matching-related methods to [MyContactRequestsState].
extension MyContactRequestsStatePatterns on MyContactRequestsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MyContactRequestsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MyContactRequestsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MyContactRequestsState value)  $default,){
final _that = this;
switch (_that) {
case _MyContactRequestsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MyContactRequestsState value)?  $default,){
final _that = this;
switch (_that) {
case _MyContactRequestsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MyContactRequestsStatus status,  List<ContactRequestEntity> requests,  JobSeekerFailure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MyContactRequestsState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MyContactRequestsStatus status,  List<ContactRequestEntity> requests,  JobSeekerFailure? failure)  $default,) {final _that = this;
switch (_that) {
case _MyContactRequestsState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MyContactRequestsStatus status,  List<ContactRequestEntity> requests,  JobSeekerFailure? failure)?  $default,) {final _that = this;
switch (_that) {
case _MyContactRequestsState() when $default != null:
return $default(_that.status,_that.requests,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _MyContactRequestsState implements MyContactRequestsState {
  const _MyContactRequestsState({this.status = MyContactRequestsStatus.initial,  List<ContactRequestEntity> requests = const <ContactRequestEntity>[], this.failure}): _requests = requests;
  

@override@JsonKey() final  MyContactRequestsStatus status;
 final  List<ContactRequestEntity> _requests;
@override@JsonKey() List<ContactRequestEntity> get requests {
  if (_requests is EqualUnmodifiableListView) return _requests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requests);
}

@override final  JobSeekerFailure? failure;

/// Create a copy of MyContactRequestsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MyContactRequestsStateCopyWith<_MyContactRequestsState> get copyWith => __$MyContactRequestsStateCopyWithImpl<_MyContactRequestsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MyContactRequestsState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.requests, _requests)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_requests),failure);
}

@override
String toString() {
    return 'MyContactRequestsState(status: $status, requests: $requests, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$MyContactRequestsStateCopyWith<$Res> implements $MyContactRequestsStateCopyWith<$Res> {
  factory _$MyContactRequestsStateCopyWith(_MyContactRequestsState value, $Res Function(_MyContactRequestsState) _then) = __$MyContactRequestsStateCopyWithImpl;
@override @useResult
$Res call({
 MyContactRequestsStatus status, List<ContactRequestEntity> requests, JobSeekerFailure? failure
});


@override $JobSeekerFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$MyContactRequestsStateCopyWithImpl<$Res>
    implements _$MyContactRequestsStateCopyWith<$Res> {
  __$MyContactRequestsStateCopyWithImpl(this._self, this._then);

  final _MyContactRequestsState _self;
  final $Res Function(_MyContactRequestsState) _then;

/// Create a copy of MyContactRequestsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? requests = null,Object? failure = freezed,}) {
  return _then(_MyContactRequestsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MyContactRequestsStatus,requests: null == requests ? _self._requests : requests // ignore: cast_nullable_to_non_nullable
as List<ContactRequestEntity>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as JobSeekerFailure?,
  ));
}

/// Create a copy of MyContactRequestsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JobSeekerFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $JobSeekerFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
