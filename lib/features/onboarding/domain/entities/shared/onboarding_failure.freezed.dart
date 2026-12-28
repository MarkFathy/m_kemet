// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OnboardingFailure {

 String? get message;
/// Create a copy of OnboardingFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingFailureCopyWith<OnboardingFailure> get copyWith => _$OnboardingFailureCopyWithImpl<OnboardingFailure>(this as OnboardingFailure, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OnboardingFailure;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingFailure&&(identical(other.message, _this.message) || other.message == _this.message));
}


@override
int get hashCode {
  final _this = this as OnboardingFailure;
  return Object.hash(runtimeType,_this.message);
}

@override
String toString() {
  final _this = this as OnboardingFailure;
  return 'OnboardingFailure(message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $OnboardingFailureCopyWith<$Res>  {
  factory $OnboardingFailureCopyWith(OnboardingFailure value, $Res Function(OnboardingFailure) _then) = _$OnboardingFailureCopyWithImpl;
@useResult
$Res call({
 String? message
});




}
/// @nodoc
class _$OnboardingFailureCopyWithImpl<$Res>
    implements $OnboardingFailureCopyWith<$Res> {
  _$OnboardingFailureCopyWithImpl(this._self, this._then);

  final OnboardingFailure _self;
  final $Res Function(OnboardingFailure) _then;

/// Create a copy of OnboardingFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = freezed,}) {
  return _then(OnboardingFailure.storage(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OnboardingFailure].
extension OnboardingFailurePatterns on OnboardingFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StorageOnboardingFailure value)?  storage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StorageOnboardingFailure() when storage != null:
return storage(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StorageOnboardingFailure value)  storage,}){
final _that = this;
switch (_that) {
case StorageOnboardingFailure():
return storage(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StorageOnboardingFailure value)?  storage,}){
final _that = this;
switch (_that) {
case StorageOnboardingFailure() when storage != null:
return storage(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? message)?  storage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StorageOnboardingFailure() when storage != null:
return storage(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? message)  storage,}) {final _that = this;
switch (_that) {
case StorageOnboardingFailure():
return storage(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? message)?  storage,}) {final _that = this;
switch (_that) {
case StorageOnboardingFailure() when storage != null:
return storage(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class StorageOnboardingFailure implements OnboardingFailure {
  const StorageOnboardingFailure({this.message});
  

@override final  String? message;

/// Create a copy of OnboardingFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorageOnboardingFailureCopyWith<StorageOnboardingFailure> get copyWith => _$StorageOnboardingFailureCopyWithImpl<StorageOnboardingFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StorageOnboardingFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'OnboardingFailure.storage(message: $message)';
}


}

/// @nodoc
abstract mixin class $StorageOnboardingFailureCopyWith<$Res> implements $OnboardingFailureCopyWith<$Res> {
  factory $StorageOnboardingFailureCopyWith(StorageOnboardingFailure value, $Res Function(StorageOnboardingFailure) _then) = _$StorageOnboardingFailureCopyWithImpl;
@override @useResult
$Res call({
 String? message
});




}
/// @nodoc
class _$StorageOnboardingFailureCopyWithImpl<$Res>
    implements $StorageOnboardingFailureCopyWith<$Res> {
  _$StorageOnboardingFailureCopyWithImpl(this._self, this._then);

  final StorageOnboardingFailure _self;
  final $Res Function(StorageOnboardingFailure) _then;

/// Create a copy of OnboardingFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = freezed,}) {
  return _then(StorageOnboardingFailure(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
