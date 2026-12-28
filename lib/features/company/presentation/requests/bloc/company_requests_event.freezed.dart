// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'company_requests_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CompanyRequestsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CompanyRequestsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CompanyRequestsEvent()';
}


}

/// @nodoc
class $CompanyRequestsEventCopyWith<$Res>  {
$CompanyRequestsEventCopyWith(CompanyRequestsEvent _, $Res Function(CompanyRequestsEvent) __);
}


/// Adds pattern-matching-related methods to [CompanyRequestsEvent].
extension CompanyRequestsEventPatterns on CompanyRequestsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CompanyRequestsFetchRequested value)?  fetchRequested,TResult Function( CompanyRequestsConnectivityRestored value)?  connectivityRestored,TResult Function( CompanyRequestsSessionReset value)?  sessionReset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CompanyRequestsFetchRequested() when fetchRequested != null:
return fetchRequested(_that);case CompanyRequestsConnectivityRestored() when connectivityRestored != null:
return connectivityRestored(_that);case CompanyRequestsSessionReset() when sessionReset != null:
return sessionReset(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CompanyRequestsFetchRequested value)  fetchRequested,required TResult Function( CompanyRequestsConnectivityRestored value)  connectivityRestored,required TResult Function( CompanyRequestsSessionReset value)  sessionReset,}){
final _that = this;
switch (_that) {
case CompanyRequestsFetchRequested():
return fetchRequested(_that);case CompanyRequestsConnectivityRestored():
return connectivityRestored(_that);case CompanyRequestsSessionReset():
return sessionReset(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CompanyRequestsFetchRequested value)?  fetchRequested,TResult? Function( CompanyRequestsConnectivityRestored value)?  connectivityRestored,TResult? Function( CompanyRequestsSessionReset value)?  sessionReset,}){
final _that = this;
switch (_that) {
case CompanyRequestsFetchRequested() when fetchRequested != null:
return fetchRequested(_that);case CompanyRequestsConnectivityRestored() when connectivityRestored != null:
return connectivityRestored(_that);case CompanyRequestsSessionReset() when sessionReset != null:
return sessionReset(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool isRefresh,  Completer<void>? completion)?  fetchRequested,TResult Function()?  connectivityRestored,TResult Function()?  sessionReset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CompanyRequestsFetchRequested() when fetchRequested != null:
return fetchRequested(_that.isRefresh,_that.completion);case CompanyRequestsConnectivityRestored() when connectivityRestored != null:
return connectivityRestored();case CompanyRequestsSessionReset() when sessionReset != null:
return sessionReset();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool isRefresh,  Completer<void>? completion)  fetchRequested,required TResult Function()  connectivityRestored,required TResult Function()  sessionReset,}) {final _that = this;
switch (_that) {
case CompanyRequestsFetchRequested():
return fetchRequested(_that.isRefresh,_that.completion);case CompanyRequestsConnectivityRestored():
return connectivityRestored();case CompanyRequestsSessionReset():
return sessionReset();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool isRefresh,  Completer<void>? completion)?  fetchRequested,TResult? Function()?  connectivityRestored,TResult? Function()?  sessionReset,}) {final _that = this;
switch (_that) {
case CompanyRequestsFetchRequested() when fetchRequested != null:
return fetchRequested(_that.isRefresh,_that.completion);case CompanyRequestsConnectivityRestored() when connectivityRestored != null:
return connectivityRestored();case CompanyRequestsSessionReset() when sessionReset != null:
return sessionReset();case _:
  return null;

}
}

}

/// @nodoc


class CompanyRequestsFetchRequested implements CompanyRequestsEvent {
  const CompanyRequestsFetchRequested({this.isRefresh = false, this.completion});
  

@JsonKey() final  bool isRefresh;
 final  Completer<void>? completion;

/// Create a copy of CompanyRequestsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompanyRequestsFetchRequestedCopyWith<CompanyRequestsFetchRequested> get copyWith => _$CompanyRequestsFetchRequestedCopyWithImpl<CompanyRequestsFetchRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CompanyRequestsFetchRequested&&(identical(other.isRefresh, isRefresh) || other.isRefresh == isRefresh)&&(identical(other.completion, completion) || other.completion == completion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isRefresh,completion);
}

@override
String toString() {
    return 'CompanyRequestsEvent.fetchRequested(isRefresh: $isRefresh, completion: $completion)';
}


}

/// @nodoc
abstract mixin class $CompanyRequestsFetchRequestedCopyWith<$Res> implements $CompanyRequestsEventCopyWith<$Res> {
  factory $CompanyRequestsFetchRequestedCopyWith(CompanyRequestsFetchRequested value, $Res Function(CompanyRequestsFetchRequested) _then) = _$CompanyRequestsFetchRequestedCopyWithImpl;
@useResult
$Res call({
 bool isRefresh, Completer<void>? completion
});




}
/// @nodoc
class _$CompanyRequestsFetchRequestedCopyWithImpl<$Res>
    implements $CompanyRequestsFetchRequestedCopyWith<$Res> {
  _$CompanyRequestsFetchRequestedCopyWithImpl(this._self, this._then);

  final CompanyRequestsFetchRequested _self;
  final $Res Function(CompanyRequestsFetchRequested) _then;

/// Create a copy of CompanyRequestsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isRefresh = null,Object? completion = freezed,}) {
  return _then(CompanyRequestsFetchRequested(
isRefresh: null == isRefresh ? _self.isRefresh : isRefresh // ignore: cast_nullable_to_non_nullable
as bool,completion: freezed == completion ? _self.completion : completion // ignore: cast_nullable_to_non_nullable
as Completer<void>?,
  ));
}


}

/// @nodoc


class CompanyRequestsConnectivityRestored implements CompanyRequestsEvent {
  const CompanyRequestsConnectivityRestored();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CompanyRequestsConnectivityRestored);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CompanyRequestsEvent.connectivityRestored()';
}


}




/// @nodoc


class CompanyRequestsSessionReset implements CompanyRequestsEvent {
  const CompanyRequestsSessionReset();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CompanyRequestsSessionReset);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CompanyRequestsEvent.sessionReset()';
}


}




// dart format on
