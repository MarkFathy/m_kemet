// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_type_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserTypeEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UserTypeEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'UserTypeEvent()';
}


}

/// @nodoc
class $UserTypeEventCopyWith<$Res>  {
$UserTypeEventCopyWith(UserTypeEvent _, $Res Function(UserTypeEvent) __);
}


/// Adds pattern-matching-related methods to [UserTypeEvent].
extension UserTypeEventPatterns on UserTypeEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( UserTypeSelected value)?  selected,TResult Function( UserTypeConfirmed value)?  confirmed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case UserTypeSelected() when selected != null:
return selected(_that);case UserTypeConfirmed() when confirmed != null:
return confirmed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( UserTypeSelected value)  selected,required TResult Function( UserTypeConfirmed value)  confirmed,}){
final _that = this;
switch (_that) {
case UserTypeSelected():
return selected(_that);case UserTypeConfirmed():
return confirmed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( UserTypeSelected value)?  selected,TResult? Function( UserTypeConfirmed value)?  confirmed,}){
final _that = this;
switch (_that) {
case UserTypeSelected() when selected != null:
return selected(_that);case UserTypeConfirmed() when confirmed != null:
return confirmed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( UserType userType)?  selected,TResult Function()?  confirmed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case UserTypeSelected() when selected != null:
return selected(_that.userType);case UserTypeConfirmed() when confirmed != null:
return confirmed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( UserType userType)  selected,required TResult Function()  confirmed,}) {final _that = this;
switch (_that) {
case UserTypeSelected():
return selected(_that.userType);case UserTypeConfirmed():
return confirmed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( UserType userType)?  selected,TResult? Function()?  confirmed,}) {final _that = this;
switch (_that) {
case UserTypeSelected() when selected != null:
return selected(_that.userType);case UserTypeConfirmed() when confirmed != null:
return confirmed();case _:
  return null;

}
}

}

/// @nodoc


class UserTypeSelected implements UserTypeEvent {
  const UserTypeSelected(this.userType);
  

 final  UserType userType;

/// Create a copy of UserTypeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserTypeSelectedCopyWith<UserTypeSelected> get copyWith => _$UserTypeSelectedCopyWithImpl<UserTypeSelected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UserTypeSelected&&(identical(other.userType, userType) || other.userType == userType));
}


@override
int get hashCode {
    return Object.hash(runtimeType,userType);
}

@override
String toString() {
    return 'UserTypeEvent.selected(userType: $userType)';
}


}

/// @nodoc
abstract mixin class $UserTypeSelectedCopyWith<$Res> implements $UserTypeEventCopyWith<$Res> {
  factory $UserTypeSelectedCopyWith(UserTypeSelected value, $Res Function(UserTypeSelected) _then) = _$UserTypeSelectedCopyWithImpl;
@useResult
$Res call({
 UserType userType
});




}
/// @nodoc
class _$UserTypeSelectedCopyWithImpl<$Res>
    implements $UserTypeSelectedCopyWith<$Res> {
  _$UserTypeSelectedCopyWithImpl(this._self, this._then);

  final UserTypeSelected _self;
  final $Res Function(UserTypeSelected) _then;

/// Create a copy of UserTypeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userType = null,}) {
  return _then(UserTypeSelected(
null == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as UserType,
  ));
}


}

/// @nodoc


class UserTypeConfirmed implements UserTypeEvent {
  const UserTypeConfirmed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UserTypeConfirmed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'UserTypeEvent.confirmed()';
}


}




// dart format on
