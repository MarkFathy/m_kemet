// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'candidate_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CandidateDetailState {

 CandidateEntity get candidate; CandidateDetailStatus get status; CompanyFailure? get failure; bool get isContactRequestSent; bool get isSendingContactRequest; String? get contactRequestMessage; String? get contactRequestStatusLabel;
/// Create a copy of CandidateDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CandidateDetailStateCopyWith<CandidateDetailState> get copyWith => _$CandidateDetailStateCopyWithImpl<CandidateDetailState>(this as CandidateDetailState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CandidateDetailState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CandidateDetailState&&(identical(other.candidate, _this.candidate) || other.candidate == _this.candidate)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.isContactRequestSent, _this.isContactRequestSent) || other.isContactRequestSent == _this.isContactRequestSent)&&(identical(other.isSendingContactRequest, _this.isSendingContactRequest) || other.isSendingContactRequest == _this.isSendingContactRequest)&&(identical(other.contactRequestMessage, _this.contactRequestMessage) || other.contactRequestMessage == _this.contactRequestMessage)&&(identical(other.contactRequestStatusLabel, _this.contactRequestStatusLabel) || other.contactRequestStatusLabel == _this.contactRequestStatusLabel));
}


@override
int get hashCode {
  final _this = this as CandidateDetailState;
  return Object.hash(runtimeType,_this.candidate,_this.status,_this.failure,_this.isContactRequestSent,_this.isSendingContactRequest,_this.contactRequestMessage,_this.contactRequestStatusLabel);
}

@override
String toString() {
  final _this = this as CandidateDetailState;
  return 'CandidateDetailState(candidate: ${_this.candidate}, status: ${_this.status}, failure: ${_this.failure}, isContactRequestSent: ${_this.isContactRequestSent}, isSendingContactRequest: ${_this.isSendingContactRequest}, contactRequestMessage: ${_this.contactRequestMessage}, contactRequestStatusLabel: ${_this.contactRequestStatusLabel})';
}


}

/// @nodoc
abstract mixin class $CandidateDetailStateCopyWith<$Res>  {
  factory $CandidateDetailStateCopyWith(CandidateDetailState value, $Res Function(CandidateDetailState) _then) = _$CandidateDetailStateCopyWithImpl;
@useResult
$Res call({
 CandidateEntity candidate, CandidateDetailStatus status, CompanyFailure? failure, bool isContactRequestSent, bool isSendingContactRequest, String? contactRequestMessage, String? contactRequestStatusLabel
});


$CandidateEntityCopyWith<$Res> get candidate;$CompanyFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$CandidateDetailStateCopyWithImpl<$Res>
    implements $CandidateDetailStateCopyWith<$Res> {
  _$CandidateDetailStateCopyWithImpl(this._self, this._then);

  final CandidateDetailState _self;
  final $Res Function(CandidateDetailState) _then;

/// Create a copy of CandidateDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? candidate = null,Object? status = null,Object? failure = freezed,Object? isContactRequestSent = null,Object? isSendingContactRequest = null,Object? contactRequestMessage = freezed,Object? contactRequestStatusLabel = freezed,}) {
  return _then(CandidateDetailState(
candidate: null == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as CandidateEntity,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CandidateDetailStatus,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as CompanyFailure?,isContactRequestSent: null == isContactRequestSent ? _self.isContactRequestSent : isContactRequestSent // ignore: cast_nullable_to_non_nullable
as bool,isSendingContactRequest: null == isSendingContactRequest ? _self.isSendingContactRequest : isSendingContactRequest // ignore: cast_nullable_to_non_nullable
as bool,contactRequestMessage: freezed == contactRequestMessage ? _self.contactRequestMessage : contactRequestMessage // ignore: cast_nullable_to_non_nullable
as String?,contactRequestStatusLabel: freezed == contactRequestStatusLabel ? _self.contactRequestStatusLabel : contactRequestStatusLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of CandidateDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateEntityCopyWith<$Res> get candidate {
  
  return $CandidateEntityCopyWith<$Res>(_self.candidate, (value) {
    return _then(_self.copyWith(candidate: value));
  });
}/// Create a copy of CandidateDetailState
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


/// Adds pattern-matching-related methods to [CandidateDetailState].
extension CandidateDetailStatePatterns on CandidateDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CandidateDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CandidateDetailState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CandidateDetailState value)  $default,){
final _that = this;
switch (_that) {
case _CandidateDetailState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CandidateDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _CandidateDetailState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CandidateEntity candidate,  CandidateDetailStatus status,  CompanyFailure? failure,  bool isContactRequestSent,  bool isSendingContactRequest,  String? contactRequestMessage,  String? contactRequestStatusLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CandidateDetailState() when $default != null:
return $default(_that.candidate,_that.status,_that.failure,_that.isContactRequestSent,_that.isSendingContactRequest,_that.contactRequestMessage,_that.contactRequestStatusLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CandidateEntity candidate,  CandidateDetailStatus status,  CompanyFailure? failure,  bool isContactRequestSent,  bool isSendingContactRequest,  String? contactRequestMessage,  String? contactRequestStatusLabel)  $default,) {final _that = this;
switch (_that) {
case _CandidateDetailState():
return $default(_that.candidate,_that.status,_that.failure,_that.isContactRequestSent,_that.isSendingContactRequest,_that.contactRequestMessage,_that.contactRequestStatusLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CandidateEntity candidate,  CandidateDetailStatus status,  CompanyFailure? failure,  bool isContactRequestSent,  bool isSendingContactRequest,  String? contactRequestMessage,  String? contactRequestStatusLabel)?  $default,) {final _that = this;
switch (_that) {
case _CandidateDetailState() when $default != null:
return $default(_that.candidate,_that.status,_that.failure,_that.isContactRequestSent,_that.isSendingContactRequest,_that.contactRequestMessage,_that.contactRequestStatusLabel);case _:
  return null;

}
}

}

/// @nodoc


class _CandidateDetailState implements CandidateDetailState {
  const _CandidateDetailState({required this.candidate, this.status = CandidateDetailStatus.initial, this.failure, this.isContactRequestSent = false, this.isSendingContactRequest = false, this.contactRequestMessage, this.contactRequestStatusLabel});
  

@override final  CandidateEntity candidate;
@override@JsonKey() final  CandidateDetailStatus status;
@override final  CompanyFailure? failure;
@override@JsonKey() final  bool isContactRequestSent;
@override@JsonKey() final  bool isSendingContactRequest;
@override final  String? contactRequestMessage;
@override final  String? contactRequestStatusLabel;

/// Create a copy of CandidateDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CandidateDetailStateCopyWith<_CandidateDetailState> get copyWith => __$CandidateDetailStateCopyWithImpl<_CandidateDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CandidateDetailState&&(identical(other.candidate, candidate) || other.candidate == candidate)&&(identical(other.status, status) || other.status == status)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.isContactRequestSent, isContactRequestSent) || other.isContactRequestSent == isContactRequestSent)&&(identical(other.isSendingContactRequest, isSendingContactRequest) || other.isSendingContactRequest == isSendingContactRequest)&&(identical(other.contactRequestMessage, contactRequestMessage) || other.contactRequestMessage == contactRequestMessage)&&(identical(other.contactRequestStatusLabel, contactRequestStatusLabel) || other.contactRequestStatusLabel == contactRequestStatusLabel));
}


@override
int get hashCode {
    return Object.hash(runtimeType,candidate,status,failure,isContactRequestSent,isSendingContactRequest,contactRequestMessage,contactRequestStatusLabel);
}

@override
String toString() {
    return 'CandidateDetailState(candidate: $candidate, status: $status, failure: $failure, isContactRequestSent: $isContactRequestSent, isSendingContactRequest: $isSendingContactRequest, contactRequestMessage: $contactRequestMessage, contactRequestStatusLabel: $contactRequestStatusLabel)';
}


}

/// @nodoc
abstract mixin class _$CandidateDetailStateCopyWith<$Res> implements $CandidateDetailStateCopyWith<$Res> {
  factory _$CandidateDetailStateCopyWith(_CandidateDetailState value, $Res Function(_CandidateDetailState) _then) = __$CandidateDetailStateCopyWithImpl;
@override @useResult
$Res call({
 CandidateEntity candidate, CandidateDetailStatus status, CompanyFailure? failure, bool isContactRequestSent, bool isSendingContactRequest, String? contactRequestMessage, String? contactRequestStatusLabel
});


@override $CandidateEntityCopyWith<$Res> get candidate;@override $CompanyFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$CandidateDetailStateCopyWithImpl<$Res>
    implements _$CandidateDetailStateCopyWith<$Res> {
  __$CandidateDetailStateCopyWithImpl(this._self, this._then);

  final _CandidateDetailState _self;
  final $Res Function(_CandidateDetailState) _then;

/// Create a copy of CandidateDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? candidate = null,Object? status = null,Object? failure = freezed,Object? isContactRequestSent = null,Object? isSendingContactRequest = null,Object? contactRequestMessage = freezed,Object? contactRequestStatusLabel = freezed,}) {
  return _then(_CandidateDetailState(
candidate: null == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as CandidateEntity,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CandidateDetailStatus,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as CompanyFailure?,isContactRequestSent: null == isContactRequestSent ? _self.isContactRequestSent : isContactRequestSent // ignore: cast_nullable_to_non_nullable
as bool,isSendingContactRequest: null == isSendingContactRequest ? _self.isSendingContactRequest : isSendingContactRequest // ignore: cast_nullable_to_non_nullable
as bool,contactRequestMessage: freezed == contactRequestMessage ? _self.contactRequestMessage : contactRequestMessage // ignore: cast_nullable_to_non_nullable
as String?,contactRequestStatusLabel: freezed == contactRequestStatusLabel ? _self.contactRequestStatusLabel : contactRequestStatusLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of CandidateDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateEntityCopyWith<$Res> get candidate {
  
  return $CandidateEntityCopyWith<$Res>(_self.candidate, (value) {
    return _then(_self.copyWith(candidate: value));
  });
}/// Create a copy of CandidateDetailState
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
