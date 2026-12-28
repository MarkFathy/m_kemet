// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'company_main_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CompanyMainState {

 int get currentIndex; Set<int> get visitedTabs;
/// Create a copy of CompanyMainState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompanyMainStateCopyWith<CompanyMainState> get copyWith => _$CompanyMainStateCopyWithImpl<CompanyMainState>(this as CompanyMainState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CompanyMainState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompanyMainState&&(identical(other.currentIndex, _this.currentIndex) || other.currentIndex == _this.currentIndex)&&const DeepCollectionEquality().equals(other.visitedTabs, _this.visitedTabs));
}


@override
int get hashCode {
  final _this = this as CompanyMainState;
  return Object.hash(runtimeType,_this.currentIndex,const DeepCollectionEquality().hash(_this.visitedTabs));
}

@override
String toString() {
  final _this = this as CompanyMainState;
  return 'CompanyMainState(currentIndex: ${_this.currentIndex}, visitedTabs: ${_this.visitedTabs})';
}


}

/// @nodoc
abstract mixin class $CompanyMainStateCopyWith<$Res>  {
  factory $CompanyMainStateCopyWith(CompanyMainState value, $Res Function(CompanyMainState) _then) = _$CompanyMainStateCopyWithImpl;
@useResult
$Res call({
 int currentIndex, Set<int> visitedTabs
});




}
/// @nodoc
class _$CompanyMainStateCopyWithImpl<$Res>
    implements $CompanyMainStateCopyWith<$Res> {
  _$CompanyMainStateCopyWithImpl(this._self, this._then);

  final CompanyMainState _self;
  final $Res Function(CompanyMainState) _then;

/// Create a copy of CompanyMainState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentIndex = null,Object? visitedTabs = null,}) {
  return _then(CompanyMainState(
currentIndex: null == currentIndex ? _self.currentIndex : currentIndex // ignore: cast_nullable_to_non_nullable
as int,visitedTabs: null == visitedTabs ? _self.visitedTabs : visitedTabs // ignore: cast_nullable_to_non_nullable
as Set<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [CompanyMainState].
extension CompanyMainStatePatterns on CompanyMainState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CompanyMainState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CompanyMainState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CompanyMainState value)  $default,){
final _that = this;
switch (_that) {
case _CompanyMainState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CompanyMainState value)?  $default,){
final _that = this;
switch (_that) {
case _CompanyMainState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int currentIndex,  Set<int> visitedTabs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CompanyMainState() when $default != null:
return $default(_that.currentIndex,_that.visitedTabs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int currentIndex,  Set<int> visitedTabs)  $default,) {final _that = this;
switch (_that) {
case _CompanyMainState():
return $default(_that.currentIndex,_that.visitedTabs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int currentIndex,  Set<int> visitedTabs)?  $default,) {final _that = this;
switch (_that) {
case _CompanyMainState() when $default != null:
return $default(_that.currentIndex,_that.visitedTabs);case _:
  return null;

}
}

}

/// @nodoc


class _CompanyMainState implements CompanyMainState {
  const _CompanyMainState({this.currentIndex = 0,  Set<int> visitedTabs = const <int>{0}}): _visitedTabs = visitedTabs;
  

@override@JsonKey() final  int currentIndex;
 final  Set<int> _visitedTabs;
@override@JsonKey() Set<int> get visitedTabs {
  if (_visitedTabs is EqualUnmodifiableSetView) return _visitedTabs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_visitedTabs);
}


/// Create a copy of CompanyMainState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompanyMainStateCopyWith<_CompanyMainState> get copyWith => __$CompanyMainStateCopyWithImpl<_CompanyMainState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompanyMainState&&(identical(other.currentIndex, currentIndex) || other.currentIndex == currentIndex)&&const DeepCollectionEquality().equals(other.visitedTabs, _visitedTabs));
}


@override
int get hashCode {
    return Object.hash(runtimeType,currentIndex,const DeepCollectionEquality().hash(_visitedTabs));
}

@override
String toString() {
    return 'CompanyMainState(currentIndex: $currentIndex, visitedTabs: $visitedTabs)';
}


}

/// @nodoc
abstract mixin class _$CompanyMainStateCopyWith<$Res> implements $CompanyMainStateCopyWith<$Res> {
  factory _$CompanyMainStateCopyWith(_CompanyMainState value, $Res Function(_CompanyMainState) _then) = __$CompanyMainStateCopyWithImpl;
@override @useResult
$Res call({
 int currentIndex, Set<int> visitedTabs
});




}
/// @nodoc
class __$CompanyMainStateCopyWithImpl<$Res>
    implements _$CompanyMainStateCopyWith<$Res> {
  __$CompanyMainStateCopyWithImpl(this._self, this._then);

  final _CompanyMainState _self;
  final $Res Function(_CompanyMainState) _then;

/// Create a copy of CompanyMainState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentIndex = null,Object? visitedTabs = null,}) {
  return _then(_CompanyMainState(
currentIndex: null == currentIndex ? _self.currentIndex : currentIndex // ignore: cast_nullable_to_non_nullable
as int,visitedTabs: null == visitedTabs ? _self._visitedTabs : visitedTabs // ignore: cast_nullable_to_non_nullable
as Set<int>,
  ));
}


}

// dart format on
