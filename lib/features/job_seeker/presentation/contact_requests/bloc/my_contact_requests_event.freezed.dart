// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_contact_requests_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MyContactRequestsEvent {

 bool get isRefresh; Completer<void>? get completion;
/// Create a copy of MyContactRequestsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyContactRequestsEventCopyWith<MyContactRequestsEvent> get copyWith => _$MyContactRequestsEventCopyWithImpl<MyContactRequestsEvent>(this as MyContactRequestsEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MyContactRequestsEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MyContactRequestsEvent&&(identical(other.isRefresh, _this.isRefresh) || other.isRefresh == _this.isRefresh)&&(identical(other.completion, _this.completion) || other.completion == _this.completion));
}


@override
int get hashCode {
  final _this = this as MyContactRequestsEvent;
  return Object.hash(runtimeType,_this.isRefresh,_this.completion);
}

@override
String toString() {
  final _this = this as MyContactRequestsEvent;
  return 'MyContactRequestsEvent(isRefresh: ${_this.isRefresh}, completion: ${_this.completion})';
}


}

/// @nodoc
abstract mixin class $MyContactRequestsEventCopyWith<$Res>  {
  factory $MyContactRequestsEventCopyWith(MyContactRequestsEvent value, $Res Function(MyContactRequestsEvent) _then) = _$MyContactRequestsEventCopyWithImpl;
@useResult
$Res call({
 bool isRefresh, Completer<void>? completion
});




}
/// @nodoc
class _$MyContactRequestsEventCopyWithImpl<$Res>
    implements $MyContactRequestsEventCopyWith<$Res> {
  _$MyContactRequestsEventCopyWithImpl(this._self, this._then);

  final MyContactRequestsEvent _self;
  final $Res Function(MyContactRequestsEvent) _then;

/// Create a copy of MyContactRequestsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isRefresh = null,Object? completion = freezed,}) {
  return _then(MyContactRequestsEvent.fetchRequested(
isRefresh: null == isRefresh ? _self.isRefresh : isRefresh // ignore: cast_nullable_to_non_nullable
as bool,completion: freezed == completion ? _self.completion : completion // ignore: cast_nullable_to_non_nullable
as Completer<void>?,
  ));
}

}


/// Adds pattern-matching-related methods to [MyContactRequestsEvent].
extension MyContactRequestsEventPatterns on MyContactRequestsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MyContactRequestsFetchRequested value)?  fetchRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MyContactRequestsFetchRequested() when fetchRequested != null:
return fetchRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MyContactRequestsFetchRequested value)  fetchRequested,}){
final _that = this;
switch (_that) {
case MyContactRequestsFetchRequested():
return fetchRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MyContactRequestsFetchRequested value)?  fetchRequested,}){
final _that = this;
switch (_that) {
case MyContactRequestsFetchRequested() when fetchRequested != null:
return fetchRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool isRefresh,  Completer<void>? completion)?  fetchRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MyContactRequestsFetchRequested() when fetchRequested != null:
return fetchRequested(_that.isRefresh,_that.completion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool isRefresh,  Completer<void>? completion)  fetchRequested,}) {final _that = this;
switch (_that) {
case MyContactRequestsFetchRequested():
return fetchRequested(_that.isRefresh,_that.completion);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool isRefresh,  Completer<void>? completion)?  fetchRequested,}) {final _that = this;
switch (_that) {
case MyContactRequestsFetchRequested() when fetchRequested != null:
return fetchRequested(_that.isRefresh,_that.completion);case _:
  return null;

}
}

}

/// @nodoc


class MyContactRequestsFetchRequested implements MyContactRequestsEvent {
  const MyContactRequestsFetchRequested({this.isRefresh = false, this.completion});
  

@override@JsonKey() final  bool isRefresh;
@override final  Completer<void>? completion;

/// Create a copy of MyContactRequestsEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MyContactRequestsFetchRequestedCopyWith<MyContactRequestsFetchRequested> get copyWith => _$MyContactRequestsFetchRequestedCopyWithImpl<MyContactRequestsFetchRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MyContactRequestsFetchRequested&&(identical(other.isRefresh, isRefresh) || other.isRefresh == isRefresh)&&(identical(other.completion, completion) || other.completion == completion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isRefresh,completion);
}

@override
String toString() {
    return 'MyContactRequestsEvent.fetchRequested(isRefresh: $isRefresh, completion: $completion)';
}


}

/// @nodoc
abstract mixin class $MyContactRequestsFetchRequestedCopyWith<$Res> implements $MyContactRequestsEventCopyWith<$Res> {
  factory $MyContactRequestsFetchRequestedCopyWith(MyContactRequestsFetchRequested value, $Res Function(MyContactRequestsFetchRequested) _then) = _$MyContactRequestsFetchRequestedCopyWithImpl;
@override @useResult
$Res call({
 bool isRefresh, Completer<void>? completion
});




}
/// @nodoc
class _$MyContactRequestsFetchRequestedCopyWithImpl<$Res>
    implements $MyContactRequestsFetchRequestedCopyWith<$Res> {
  _$MyContactRequestsFetchRequestedCopyWithImpl(this._self, this._then);

  final MyContactRequestsFetchRequested _self;
  final $Res Function(MyContactRequestsFetchRequested) _then;

/// Create a copy of MyContactRequestsEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isRefresh = null,Object? completion = freezed,}) {
  return _then(MyContactRequestsFetchRequested(
isRefresh: null == isRefresh ? _self.isRefresh : isRefresh // ignore: cast_nullable_to_non_nullable
as bool,completion: freezed == completion ? _self.completion : completion // ignore: cast_nullable_to_non_nullable
as Completer<void>?,
  ));
}


}

// dart format on
