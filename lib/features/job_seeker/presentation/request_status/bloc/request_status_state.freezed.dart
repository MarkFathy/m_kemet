// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'request_status_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RequestStatusState {

 RequestStatusLoadStatus get status; RequestApprovalStatus get approvalStatus; int? get requestId; List<CandidateDocumentEntity> get documents; JobSeekerFailure? get failure; bool get shouldNavigateToSetup;
/// Create a copy of RequestStatusState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RequestStatusStateCopyWith<RequestStatusState> get copyWith => _$RequestStatusStateCopyWithImpl<RequestStatusState>(this as RequestStatusState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RequestStatusState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RequestStatusState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.approvalStatus, _this.approvalStatus) || other.approvalStatus == _this.approvalStatus)&&(identical(other.requestId, _this.requestId) || other.requestId == _this.requestId)&&const DeepCollectionEquality().equals(other.documents, _this.documents)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.shouldNavigateToSetup, _this.shouldNavigateToSetup) || other.shouldNavigateToSetup == _this.shouldNavigateToSetup));
}


@override
int get hashCode {
  final _this = this as RequestStatusState;
  return Object.hash(runtimeType,_this.status,_this.approvalStatus,_this.requestId,const DeepCollectionEquality().hash(_this.documents),_this.failure,_this.shouldNavigateToSetup);
}

@override
String toString() {
  final _this = this as RequestStatusState;
  return 'RequestStatusState(status: ${_this.status}, approvalStatus: ${_this.approvalStatus}, requestId: ${_this.requestId}, documents: ${_this.documents}, failure: ${_this.failure}, shouldNavigateToSetup: ${_this.shouldNavigateToSetup})';
}


}

/// @nodoc
abstract mixin class $RequestStatusStateCopyWith<$Res>  {
  factory $RequestStatusStateCopyWith(RequestStatusState value, $Res Function(RequestStatusState) _then) = _$RequestStatusStateCopyWithImpl;
@useResult
$Res call({
 RequestStatusLoadStatus status, RequestApprovalStatus approvalStatus, int? requestId, List<CandidateDocumentEntity> documents, JobSeekerFailure? failure, bool shouldNavigateToSetup
});


$JobSeekerFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$RequestStatusStateCopyWithImpl<$Res>
    implements $RequestStatusStateCopyWith<$Res> {
  _$RequestStatusStateCopyWithImpl(this._self, this._then);

  final RequestStatusState _self;
  final $Res Function(RequestStatusState) _then;

/// Create a copy of RequestStatusState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? approvalStatus = null,Object? requestId = freezed,Object? documents = null,Object? failure = freezed,Object? shouldNavigateToSetup = null,}) {
  return _then(RequestStatusState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RequestStatusLoadStatus,approvalStatus: null == approvalStatus ? _self.approvalStatus : approvalStatus // ignore: cast_nullable_to_non_nullable
as RequestApprovalStatus,requestId: freezed == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as int?,documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as List<CandidateDocumentEntity>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as JobSeekerFailure?,shouldNavigateToSetup: null == shouldNavigateToSetup ? _self.shouldNavigateToSetup : shouldNavigateToSetup // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of RequestStatusState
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


/// Adds pattern-matching-related methods to [RequestStatusState].
extension RequestStatusStatePatterns on RequestStatusState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RequestStatusState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RequestStatusState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RequestStatusState value)  $default,){
final _that = this;
switch (_that) {
case _RequestStatusState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RequestStatusState value)?  $default,){
final _that = this;
switch (_that) {
case _RequestStatusState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RequestStatusLoadStatus status,  RequestApprovalStatus approvalStatus,  int? requestId,  List<CandidateDocumentEntity> documents,  JobSeekerFailure? failure,  bool shouldNavigateToSetup)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RequestStatusState() when $default != null:
return $default(_that.status,_that.approvalStatus,_that.requestId,_that.documents,_that.failure,_that.shouldNavigateToSetup);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RequestStatusLoadStatus status,  RequestApprovalStatus approvalStatus,  int? requestId,  List<CandidateDocumentEntity> documents,  JobSeekerFailure? failure,  bool shouldNavigateToSetup)  $default,) {final _that = this;
switch (_that) {
case _RequestStatusState():
return $default(_that.status,_that.approvalStatus,_that.requestId,_that.documents,_that.failure,_that.shouldNavigateToSetup);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RequestStatusLoadStatus status,  RequestApprovalStatus approvalStatus,  int? requestId,  List<CandidateDocumentEntity> documents,  JobSeekerFailure? failure,  bool shouldNavigateToSetup)?  $default,) {final _that = this;
switch (_that) {
case _RequestStatusState() when $default != null:
return $default(_that.status,_that.approvalStatus,_that.requestId,_that.documents,_that.failure,_that.shouldNavigateToSetup);case _:
  return null;

}
}

}

/// @nodoc


class _RequestStatusState implements RequestStatusState {
  const _RequestStatusState({this.status = RequestStatusLoadStatus.initial, this.approvalStatus = RequestApprovalStatus.pending, this.requestId,  List<CandidateDocumentEntity> documents = const <CandidateDocumentEntity>[], this.failure, this.shouldNavigateToSetup = false}): _documents = documents;
  

@override@JsonKey() final  RequestStatusLoadStatus status;
@override@JsonKey() final  RequestApprovalStatus approvalStatus;
@override final  int? requestId;
 final  List<CandidateDocumentEntity> _documents;
@override@JsonKey() List<CandidateDocumentEntity> get documents {
  if (_documents is EqualUnmodifiableListView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_documents);
}

@override final  JobSeekerFailure? failure;
@override@JsonKey() final  bool shouldNavigateToSetup;

/// Create a copy of RequestStatusState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequestStatusStateCopyWith<_RequestStatusState> get copyWith => __$RequestStatusStateCopyWithImpl<_RequestStatusState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequestStatusState&&(identical(other.status, status) || other.status == status)&&(identical(other.approvalStatus, approvalStatus) || other.approvalStatus == approvalStatus)&&(identical(other.requestId, requestId) || other.requestId == requestId)&&const DeepCollectionEquality().equals(other.documents, _documents)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.shouldNavigateToSetup, shouldNavigateToSetup) || other.shouldNavigateToSetup == shouldNavigateToSetup));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,approvalStatus,requestId,const DeepCollectionEquality().hash(_documents),failure,shouldNavigateToSetup);
}

@override
String toString() {
    return 'RequestStatusState(status: $status, approvalStatus: $approvalStatus, requestId: $requestId, documents: $documents, failure: $failure, shouldNavigateToSetup: $shouldNavigateToSetup)';
}


}

/// @nodoc
abstract mixin class _$RequestStatusStateCopyWith<$Res> implements $RequestStatusStateCopyWith<$Res> {
  factory _$RequestStatusStateCopyWith(_RequestStatusState value, $Res Function(_RequestStatusState) _then) = __$RequestStatusStateCopyWithImpl;
@override @useResult
$Res call({
 RequestStatusLoadStatus status, RequestApprovalStatus approvalStatus, int? requestId, List<CandidateDocumentEntity> documents, JobSeekerFailure? failure, bool shouldNavigateToSetup
});


@override $JobSeekerFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$RequestStatusStateCopyWithImpl<$Res>
    implements _$RequestStatusStateCopyWith<$Res> {
  __$RequestStatusStateCopyWithImpl(this._self, this._then);

  final _RequestStatusState _self;
  final $Res Function(_RequestStatusState) _then;

/// Create a copy of RequestStatusState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? approvalStatus = null,Object? requestId = freezed,Object? documents = null,Object? failure = freezed,Object? shouldNavigateToSetup = null,}) {
  return _then(_RequestStatusState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RequestStatusLoadStatus,approvalStatus: null == approvalStatus ? _self.approvalStatus : approvalStatus // ignore: cast_nullable_to_non_nullable
as RequestApprovalStatus,requestId: freezed == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as int?,documents: null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as List<CandidateDocumentEntity>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as JobSeekerFailure?,shouldNavigateToSetup: null == shouldNavigateToSetup ? _self.shouldNavigateToSetup : shouldNavigateToSetup // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of RequestStatusState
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
