// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'request_status_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RequestStatusEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RequestStatusEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RequestStatusEvent()';
}


}

/// @nodoc
class $RequestStatusEventCopyWith<$Res>  {
$RequestStatusEventCopyWith(RequestStatusEvent _, $Res Function(RequestStatusEvent) __);
}


/// Adds pattern-matching-related methods to [RequestStatusEvent].
extension RequestStatusEventPatterns on RequestStatusEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RequestStatusFetchRequested value)?  fetchRequested,TResult Function( RequestStatusResubmitRequested value)?  resubmitRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RequestStatusFetchRequested() when fetchRequested != null:
return fetchRequested(_that);case RequestStatusResubmitRequested() when resubmitRequested != null:
return resubmitRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RequestStatusFetchRequested value)  fetchRequested,required TResult Function( RequestStatusResubmitRequested value)  resubmitRequested,}){
final _that = this;
switch (_that) {
case RequestStatusFetchRequested():
return fetchRequested(_that);case RequestStatusResubmitRequested():
return resubmitRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RequestStatusFetchRequested value)?  fetchRequested,TResult? Function( RequestStatusResubmitRequested value)?  resubmitRequested,}){
final _that = this;
switch (_that) {
case RequestStatusFetchRequested() when fetchRequested != null:
return fetchRequested(_that);case RequestStatusResubmitRequested() when resubmitRequested != null:
return resubmitRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Completer<void>? completion)?  fetchRequested,TResult Function()?  resubmitRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RequestStatusFetchRequested() when fetchRequested != null:
return fetchRequested(_that.completion);case RequestStatusResubmitRequested() when resubmitRequested != null:
return resubmitRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Completer<void>? completion)  fetchRequested,required TResult Function()  resubmitRequested,}) {final _that = this;
switch (_that) {
case RequestStatusFetchRequested():
return fetchRequested(_that.completion);case RequestStatusResubmitRequested():
return resubmitRequested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Completer<void>? completion)?  fetchRequested,TResult? Function()?  resubmitRequested,}) {final _that = this;
switch (_that) {
case RequestStatusFetchRequested() when fetchRequested != null:
return fetchRequested(_that.completion);case RequestStatusResubmitRequested() when resubmitRequested != null:
return resubmitRequested();case _:
  return null;

}
}

}

/// @nodoc


class RequestStatusFetchRequested implements RequestStatusEvent {
  const RequestStatusFetchRequested({this.completion});
  

 final  Completer<void>? completion;

/// Create a copy of RequestStatusEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RequestStatusFetchRequestedCopyWith<RequestStatusFetchRequested> get copyWith => _$RequestStatusFetchRequestedCopyWithImpl<RequestStatusFetchRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RequestStatusFetchRequested&&(identical(other.completion, completion) || other.completion == completion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,completion);
}

@override
String toString() {
    return 'RequestStatusEvent.fetchRequested(completion: $completion)';
}


}

/// @nodoc
abstract mixin class $RequestStatusFetchRequestedCopyWith<$Res> implements $RequestStatusEventCopyWith<$Res> {
  factory $RequestStatusFetchRequestedCopyWith(RequestStatusFetchRequested value, $Res Function(RequestStatusFetchRequested) _then) = _$RequestStatusFetchRequestedCopyWithImpl;
@useResult
$Res call({
 Completer<void>? completion
});




}
/// @nodoc
class _$RequestStatusFetchRequestedCopyWithImpl<$Res>
    implements $RequestStatusFetchRequestedCopyWith<$Res> {
  _$RequestStatusFetchRequestedCopyWithImpl(this._self, this._then);

  final RequestStatusFetchRequested _self;
  final $Res Function(RequestStatusFetchRequested) _then;

/// Create a copy of RequestStatusEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? completion = freezed,}) {
  return _then(RequestStatusFetchRequested(
completion: freezed == completion ? _self.completion : completion // ignore: cast_nullable_to_non_nullable
as Completer<void>?,
  ));
}


}

/// @nodoc


class RequestStatusResubmitRequested implements RequestStatusEvent {
  const RequestStatusResubmitRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RequestStatusResubmitRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RequestStatusEvent.resubmitRequested()';
}


}




// dart format on
