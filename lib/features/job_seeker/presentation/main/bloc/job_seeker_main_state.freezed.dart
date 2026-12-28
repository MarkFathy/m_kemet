// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'job_seeker_main_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$JobSeekerMainState {

 int get currentIndex;
/// Create a copy of JobSeekerMainState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobSeekerMainStateCopyWith<JobSeekerMainState> get copyWith => _$JobSeekerMainStateCopyWithImpl<JobSeekerMainState>(this as JobSeekerMainState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as JobSeekerMainState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobSeekerMainState&&(identical(other.currentIndex, _this.currentIndex) || other.currentIndex == _this.currentIndex));
}


@override
int get hashCode {
  final _this = this as JobSeekerMainState;
  return Object.hash(runtimeType,_this.currentIndex);
}

@override
String toString() {
  final _this = this as JobSeekerMainState;
  return 'JobSeekerMainState(currentIndex: ${_this.currentIndex})';
}


}

/// @nodoc
abstract mixin class $JobSeekerMainStateCopyWith<$Res>  {
  factory $JobSeekerMainStateCopyWith(JobSeekerMainState value, $Res Function(JobSeekerMainState) _then) = _$JobSeekerMainStateCopyWithImpl;
@useResult
$Res call({
 int currentIndex
});




}
/// @nodoc
class _$JobSeekerMainStateCopyWithImpl<$Res>
    implements $JobSeekerMainStateCopyWith<$Res> {
  _$JobSeekerMainStateCopyWithImpl(this._self, this._then);

  final JobSeekerMainState _self;
  final $Res Function(JobSeekerMainState) _then;

/// Create a copy of JobSeekerMainState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentIndex = null,}) {
  return _then(JobSeekerMainState(
currentIndex: null == currentIndex ? _self.currentIndex : currentIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [JobSeekerMainState].
extension JobSeekerMainStatePatterns on JobSeekerMainState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JobSeekerMainState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JobSeekerMainState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JobSeekerMainState value)  $default,){
final _that = this;
switch (_that) {
case _JobSeekerMainState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JobSeekerMainState value)?  $default,){
final _that = this;
switch (_that) {
case _JobSeekerMainState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int currentIndex)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JobSeekerMainState() when $default != null:
return $default(_that.currentIndex);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int currentIndex)  $default,) {final _that = this;
switch (_that) {
case _JobSeekerMainState():
return $default(_that.currentIndex);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int currentIndex)?  $default,) {final _that = this;
switch (_that) {
case _JobSeekerMainState() when $default != null:
return $default(_that.currentIndex);case _:
  return null;

}
}

}

/// @nodoc


class _JobSeekerMainState implements JobSeekerMainState {
  const _JobSeekerMainState({this.currentIndex = 0});
  

@override@JsonKey() final  int currentIndex;

/// Create a copy of JobSeekerMainState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobSeekerMainStateCopyWith<_JobSeekerMainState> get copyWith => __$JobSeekerMainStateCopyWithImpl<_JobSeekerMainState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JobSeekerMainState&&(identical(other.currentIndex, currentIndex) || other.currentIndex == currentIndex));
}


@override
int get hashCode {
    return Object.hash(runtimeType,currentIndex);
}

@override
String toString() {
    return 'JobSeekerMainState(currentIndex: $currentIndex)';
}


}

/// @nodoc
abstract mixin class _$JobSeekerMainStateCopyWith<$Res> implements $JobSeekerMainStateCopyWith<$Res> {
  factory _$JobSeekerMainStateCopyWith(_JobSeekerMainState value, $Res Function(_JobSeekerMainState) _then) = __$JobSeekerMainStateCopyWithImpl;
@override @useResult
$Res call({
 int currentIndex
});




}
/// @nodoc
class __$JobSeekerMainStateCopyWithImpl<$Res>
    implements _$JobSeekerMainStateCopyWith<$Res> {
  __$JobSeekerMainStateCopyWithImpl(this._self, this._then);

  final _JobSeekerMainState _self;
  final $Res Function(_JobSeekerMainState) _then;

/// Create a copy of JobSeekerMainState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentIndex = null,}) {
  return _then(_JobSeekerMainState(
currentIndex: null == currentIndex ? _self.currentIndex : currentIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
