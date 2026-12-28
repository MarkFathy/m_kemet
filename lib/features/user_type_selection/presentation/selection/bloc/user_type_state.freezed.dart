// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_type_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserTypeState {

 UserType? get selectedUserType; bool get isSaved;
/// Create a copy of UserTypeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserTypeStateCopyWith<UserTypeState> get copyWith => _$UserTypeStateCopyWithImpl<UserTypeState>(this as UserTypeState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UserTypeState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserTypeState&&(identical(other.selectedUserType, _this.selectedUserType) || other.selectedUserType == _this.selectedUserType)&&(identical(other.isSaved, _this.isSaved) || other.isSaved == _this.isSaved));
}


@override
int get hashCode {
  final _this = this as UserTypeState;
  return Object.hash(runtimeType,_this.selectedUserType,_this.isSaved);
}

@override
String toString() {
  final _this = this as UserTypeState;
  return 'UserTypeState(selectedUserType: ${_this.selectedUserType}, isSaved: ${_this.isSaved})';
}


}

/// @nodoc
abstract mixin class $UserTypeStateCopyWith<$Res>  {
  factory $UserTypeStateCopyWith(UserTypeState value, $Res Function(UserTypeState) _then) = _$UserTypeStateCopyWithImpl;
@useResult
$Res call({
 UserType? selectedUserType, bool isSaved
});




}
/// @nodoc
class _$UserTypeStateCopyWithImpl<$Res>
    implements $UserTypeStateCopyWith<$Res> {
  _$UserTypeStateCopyWithImpl(this._self, this._then);

  final UserTypeState _self;
  final $Res Function(UserTypeState) _then;

/// Create a copy of UserTypeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedUserType = freezed,Object? isSaved = null,}) {
  return _then(UserTypeState(
selectedUserType: freezed == selectedUserType ? _self.selectedUserType : selectedUserType // ignore: cast_nullable_to_non_nullable
as UserType?,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [UserTypeState].
extension UserTypeStatePatterns on UserTypeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserTypeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserTypeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserTypeState value)  $default,){
final _that = this;
switch (_that) {
case _UserTypeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserTypeState value)?  $default,){
final _that = this;
switch (_that) {
case _UserTypeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UserType? selectedUserType,  bool isSaved)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserTypeState() when $default != null:
return $default(_that.selectedUserType,_that.isSaved);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UserType? selectedUserType,  bool isSaved)  $default,) {final _that = this;
switch (_that) {
case _UserTypeState():
return $default(_that.selectedUserType,_that.isSaved);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UserType? selectedUserType,  bool isSaved)?  $default,) {final _that = this;
switch (_that) {
case _UserTypeState() when $default != null:
return $default(_that.selectedUserType,_that.isSaved);case _:
  return null;

}
}

}

/// @nodoc


class _UserTypeState implements UserTypeState {
  const _UserTypeState({this.selectedUserType, this.isSaved = false});
  

@override final  UserType? selectedUserType;
@override@JsonKey() final  bool isSaved;

/// Create a copy of UserTypeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserTypeStateCopyWith<_UserTypeState> get copyWith => __$UserTypeStateCopyWithImpl<_UserTypeState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserTypeState&&(identical(other.selectedUserType, selectedUserType) || other.selectedUserType == selectedUserType)&&(identical(other.isSaved, isSaved) || other.isSaved == isSaved));
}


@override
int get hashCode {
    return Object.hash(runtimeType,selectedUserType,isSaved);
}

@override
String toString() {
    return 'UserTypeState(selectedUserType: $selectedUserType, isSaved: $isSaved)';
}


}

/// @nodoc
abstract mixin class _$UserTypeStateCopyWith<$Res> implements $UserTypeStateCopyWith<$Res> {
  factory _$UserTypeStateCopyWith(_UserTypeState value, $Res Function(_UserTypeState) _then) = __$UserTypeStateCopyWithImpl;
@override @useResult
$Res call({
 UserType? selectedUserType, bool isSaved
});




}
/// @nodoc
class __$UserTypeStateCopyWithImpl<$Res>
    implements _$UserTypeStateCopyWith<$Res> {
  __$UserTypeStateCopyWithImpl(this._self, this._then);

  final _UserTypeState _self;
  final $Res Function(_UserTypeState) _then;

/// Create a copy of UserTypeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedUserType = freezed,Object? isSaved = null,}) {
  return _then(_UserTypeState(
selectedUserType: freezed == selectedUserType ? _self.selectedUserType : selectedUserType // ignore: cast_nullable_to_non_nullable
as UserType?,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
