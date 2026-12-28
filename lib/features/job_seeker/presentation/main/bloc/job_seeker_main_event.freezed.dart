// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'job_seeker_main_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$JobSeekerMainEvent {

 int get index;
/// Create a copy of JobSeekerMainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobSeekerMainEventCopyWith<JobSeekerMainEvent> get copyWith => _$JobSeekerMainEventCopyWithImpl<JobSeekerMainEvent>(this as JobSeekerMainEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as JobSeekerMainEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobSeekerMainEvent&&(identical(other.index, _this.index) || other.index == _this.index));
}


@override
int get hashCode {
  final _this = this as JobSeekerMainEvent;
  return Object.hash(runtimeType,_this.index);
}

@override
String toString() {
  final _this = this as JobSeekerMainEvent;
  return 'JobSeekerMainEvent(index: ${_this.index})';
}


}

/// @nodoc
abstract mixin class $JobSeekerMainEventCopyWith<$Res>  {
  factory $JobSeekerMainEventCopyWith(JobSeekerMainEvent value, $Res Function(JobSeekerMainEvent) _then) = _$JobSeekerMainEventCopyWithImpl;
@useResult
$Res call({
 int index
});




}
/// @nodoc
class _$JobSeekerMainEventCopyWithImpl<$Res>
    implements $JobSeekerMainEventCopyWith<$Res> {
  _$JobSeekerMainEventCopyWithImpl(this._self, this._then);

  final JobSeekerMainEvent _self;
  final $Res Function(JobSeekerMainEvent) _then;

/// Create a copy of JobSeekerMainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = null,}) {
  return _then(JobSeekerMainEvent.tabSelected(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [JobSeekerMainEvent].
extension JobSeekerMainEventPatterns on JobSeekerMainEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( JobSeekerMainTabSelected value)?  tabSelected,required TResult orElse(),}){
final _that = this;
switch (_that) {
case JobSeekerMainTabSelected() when tabSelected != null:
return tabSelected(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( JobSeekerMainTabSelected value)  tabSelected,}){
final _that = this;
switch (_that) {
case JobSeekerMainTabSelected():
return tabSelected(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( JobSeekerMainTabSelected value)?  tabSelected,}){
final _that = this;
switch (_that) {
case JobSeekerMainTabSelected() when tabSelected != null:
return tabSelected(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int index)?  tabSelected,required TResult orElse(),}) {final _that = this;
switch (_that) {
case JobSeekerMainTabSelected() when tabSelected != null:
return tabSelected(_that.index);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int index)  tabSelected,}) {final _that = this;
switch (_that) {
case JobSeekerMainTabSelected():
return tabSelected(_that.index);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int index)?  tabSelected,}) {final _that = this;
switch (_that) {
case JobSeekerMainTabSelected() when tabSelected != null:
return tabSelected(_that.index);case _:
  return null;

}
}

}

/// @nodoc


class JobSeekerMainTabSelected implements JobSeekerMainEvent {
  const JobSeekerMainTabSelected(this.index);
  

@override final  int index;

/// Create a copy of JobSeekerMainEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobSeekerMainTabSelectedCopyWith<JobSeekerMainTabSelected> get copyWith => _$JobSeekerMainTabSelectedCopyWithImpl<JobSeekerMainTabSelected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JobSeekerMainTabSelected&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode {
    return Object.hash(runtimeType,index);
}

@override
String toString() {
    return 'JobSeekerMainEvent.tabSelected(index: $index)';
}


}

/// @nodoc
abstract mixin class $JobSeekerMainTabSelectedCopyWith<$Res> implements $JobSeekerMainEventCopyWith<$Res> {
  factory $JobSeekerMainTabSelectedCopyWith(JobSeekerMainTabSelected value, $Res Function(JobSeekerMainTabSelected) _then) = _$JobSeekerMainTabSelectedCopyWithImpl;
@override @useResult
$Res call({
 int index
});




}
/// @nodoc
class _$JobSeekerMainTabSelectedCopyWithImpl<$Res>
    implements $JobSeekerMainTabSelectedCopyWith<$Res> {
  _$JobSeekerMainTabSelectedCopyWithImpl(this._self, this._then);

  final JobSeekerMainTabSelected _self;
  final $Res Function(JobSeekerMainTabSelected) _then;

/// Create a copy of JobSeekerMainEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(JobSeekerMainTabSelected(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
