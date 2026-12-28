// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notifications_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationsState {

 NotificationListStatus get status; List<NotificationEntity> get notifications; int get selectedFilterIndex; bool get notificationsEnabled; bool get isTogglingStatus; NotificationsFailure? get failure; NotificationsFeedback? get feedback;
/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationsStateCopyWith<NotificationsState> get copyWith => _$NotificationsStateCopyWithImpl<NotificationsState>(this as NotificationsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NotificationsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.notifications, _this.notifications)&&(identical(other.selectedFilterIndex, _this.selectedFilterIndex) || other.selectedFilterIndex == _this.selectedFilterIndex)&&(identical(other.notificationsEnabled, _this.notificationsEnabled) || other.notificationsEnabled == _this.notificationsEnabled)&&(identical(other.isTogglingStatus, _this.isTogglingStatus) || other.isTogglingStatus == _this.isTogglingStatus)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.feedback, _this.feedback) || other.feedback == _this.feedback));
}


@override
int get hashCode {
  final _this = this as NotificationsState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.notifications),_this.selectedFilterIndex,_this.notificationsEnabled,_this.isTogglingStatus,_this.failure,_this.feedback);
}

@override
String toString() {
  final _this = this as NotificationsState;
  return 'NotificationsState(status: ${_this.status}, notifications: ${_this.notifications}, selectedFilterIndex: ${_this.selectedFilterIndex}, notificationsEnabled: ${_this.notificationsEnabled}, isTogglingStatus: ${_this.isTogglingStatus}, failure: ${_this.failure}, feedback: ${_this.feedback})';
}


}

/// @nodoc
abstract mixin class $NotificationsStateCopyWith<$Res>  {
  factory $NotificationsStateCopyWith(NotificationsState value, $Res Function(NotificationsState) _then) = _$NotificationsStateCopyWithImpl;
@useResult
$Res call({
 NotificationListStatus status, List<NotificationEntity> notifications, int selectedFilterIndex, bool notificationsEnabled, bool isTogglingStatus, NotificationsFailure? failure, NotificationsFeedback? feedback
});


$NotificationsFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$NotificationsStateCopyWithImpl<$Res>
    implements $NotificationsStateCopyWith<$Res> {
  _$NotificationsStateCopyWithImpl(this._self, this._then);

  final NotificationsState _self;
  final $Res Function(NotificationsState) _then;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? notifications = null,Object? selectedFilterIndex = null,Object? notificationsEnabled = null,Object? isTogglingStatus = null,Object? failure = freezed,Object? feedback = freezed,}) {
  return _then(NotificationsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as NotificationListStatus,notifications: null == notifications ? _self.notifications : notifications // ignore: cast_nullable_to_non_nullable
as List<NotificationEntity>,selectedFilterIndex: null == selectedFilterIndex ? _self.selectedFilterIndex : selectedFilterIndex // ignore: cast_nullable_to_non_nullable
as int,notificationsEnabled: null == notificationsEnabled ? _self.notificationsEnabled : notificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,isTogglingStatus: null == isTogglingStatus ? _self.isTogglingStatus : isTogglingStatus // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as NotificationsFailure?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as NotificationsFeedback?,
  ));
}
/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationsFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $NotificationsFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}


/// Adds pattern-matching-related methods to [NotificationsState].
extension NotificationsStatePatterns on NotificationsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationsState value)  $default,){
final _that = this;
switch (_that) {
case _NotificationsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationsState value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NotificationListStatus status,  List<NotificationEntity> notifications,  int selectedFilterIndex,  bool notificationsEnabled,  bool isTogglingStatus,  NotificationsFailure? failure,  NotificationsFeedback? feedback)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationsState() when $default != null:
return $default(_that.status,_that.notifications,_that.selectedFilterIndex,_that.notificationsEnabled,_that.isTogglingStatus,_that.failure,_that.feedback);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NotificationListStatus status,  List<NotificationEntity> notifications,  int selectedFilterIndex,  bool notificationsEnabled,  bool isTogglingStatus,  NotificationsFailure? failure,  NotificationsFeedback? feedback)  $default,) {final _that = this;
switch (_that) {
case _NotificationsState():
return $default(_that.status,_that.notifications,_that.selectedFilterIndex,_that.notificationsEnabled,_that.isTogglingStatus,_that.failure,_that.feedback);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NotificationListStatus status,  List<NotificationEntity> notifications,  int selectedFilterIndex,  bool notificationsEnabled,  bool isTogglingStatus,  NotificationsFailure? failure,  NotificationsFeedback? feedback)?  $default,) {final _that = this;
switch (_that) {
case _NotificationsState() when $default != null:
return $default(_that.status,_that.notifications,_that.selectedFilterIndex,_that.notificationsEnabled,_that.isTogglingStatus,_that.failure,_that.feedback);case _:
  return null;

}
}

}

/// @nodoc


class _NotificationsState extends NotificationsState {
  const _NotificationsState({this.status = NotificationListStatus.initial,  List<NotificationEntity> notifications = const <NotificationEntity>[], this.selectedFilterIndex = 0, this.notificationsEnabled = true, this.isTogglingStatus = false, this.failure, this.feedback}): _notifications = notifications,super._();
  

@override@JsonKey() final  NotificationListStatus status;
 final  List<NotificationEntity> _notifications;
@override@JsonKey() List<NotificationEntity> get notifications {
  if (_notifications is EqualUnmodifiableListView) return _notifications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notifications);
}

@override@JsonKey() final  int selectedFilterIndex;
@override@JsonKey() final  bool notificationsEnabled;
@override@JsonKey() final  bool isTogglingStatus;
@override final  NotificationsFailure? failure;
@override final  NotificationsFeedback? feedback;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationsStateCopyWith<_NotificationsState> get copyWith => __$NotificationsStateCopyWithImpl<_NotificationsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationsState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.notifications, _notifications)&&(identical(other.selectedFilterIndex, selectedFilterIndex) || other.selectedFilterIndex == selectedFilterIndex)&&(identical(other.notificationsEnabled, notificationsEnabled) || other.notificationsEnabled == notificationsEnabled)&&(identical(other.isTogglingStatus, isTogglingStatus) || other.isTogglingStatus == isTogglingStatus)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.feedback, feedback) || other.feedback == feedback));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_notifications),selectedFilterIndex,notificationsEnabled,isTogglingStatus,failure,feedback);
}

@override
String toString() {
    return 'NotificationsState(status: $status, notifications: $notifications, selectedFilterIndex: $selectedFilterIndex, notificationsEnabled: $notificationsEnabled, isTogglingStatus: $isTogglingStatus, failure: $failure, feedback: $feedback)';
}


}

/// @nodoc
abstract mixin class _$NotificationsStateCopyWith<$Res> implements $NotificationsStateCopyWith<$Res> {
  factory _$NotificationsStateCopyWith(_NotificationsState value, $Res Function(_NotificationsState) _then) = __$NotificationsStateCopyWithImpl;
@override @useResult
$Res call({
 NotificationListStatus status, List<NotificationEntity> notifications, int selectedFilterIndex, bool notificationsEnabled, bool isTogglingStatus, NotificationsFailure? failure, NotificationsFeedback? feedback
});


@override $NotificationsFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$NotificationsStateCopyWithImpl<$Res>
    implements _$NotificationsStateCopyWith<$Res> {
  __$NotificationsStateCopyWithImpl(this._self, this._then);

  final _NotificationsState _self;
  final $Res Function(_NotificationsState) _then;

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? notifications = null,Object? selectedFilterIndex = null,Object? notificationsEnabled = null,Object? isTogglingStatus = null,Object? failure = freezed,Object? feedback = freezed,}) {
  return _then(_NotificationsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as NotificationListStatus,notifications: null == notifications ? _self._notifications : notifications // ignore: cast_nullable_to_non_nullable
as List<NotificationEntity>,selectedFilterIndex: null == selectedFilterIndex ? _self.selectedFilterIndex : selectedFilterIndex // ignore: cast_nullable_to_non_nullable
as int,notificationsEnabled: null == notificationsEnabled ? _self.notificationsEnabled : notificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,isTogglingStatus: null == isTogglingStatus ? _self.isTogglingStatus : isTogglingStatus // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as NotificationsFailure?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as NotificationsFeedback?,
  ));
}

/// Create a copy of NotificationsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationsFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $NotificationsFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
