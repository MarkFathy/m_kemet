// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'company_detail_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CompanyDetailEvent {

 bool get isRefresh; Completer<void>? get completion;
/// Create a copy of CompanyDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompanyDetailEventCopyWith<CompanyDetailEvent> get copyWith => _$CompanyDetailEventCopyWithImpl<CompanyDetailEvent>(this as CompanyDetailEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CompanyDetailEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompanyDetailEvent&&(identical(other.isRefresh, _this.isRefresh) || other.isRefresh == _this.isRefresh)&&(identical(other.completion, _this.completion) || other.completion == _this.completion));
}


@override
int get hashCode {
  final _this = this as CompanyDetailEvent;
  return Object.hash(runtimeType,_this.isRefresh,_this.completion);
}

@override
String toString() {
  final _this = this as CompanyDetailEvent;
  return 'CompanyDetailEvent(isRefresh: ${_this.isRefresh}, completion: ${_this.completion})';
}


}

/// @nodoc
abstract mixin class $CompanyDetailEventCopyWith<$Res>  {
  factory $CompanyDetailEventCopyWith(CompanyDetailEvent value, $Res Function(CompanyDetailEvent) _then) = _$CompanyDetailEventCopyWithImpl;
@useResult
$Res call({
 bool isRefresh, Completer<void>? completion
});




}
/// @nodoc
class _$CompanyDetailEventCopyWithImpl<$Res>
    implements $CompanyDetailEventCopyWith<$Res> {
  _$CompanyDetailEventCopyWithImpl(this._self, this._then);

  final CompanyDetailEvent _self;
  final $Res Function(CompanyDetailEvent) _then;

/// Create a copy of CompanyDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isRefresh = null,Object? completion = freezed,}) {
  return _then(CompanyDetailEvent.fetchRequested(
isRefresh: null == isRefresh ? _self.isRefresh : isRefresh // ignore: cast_nullable_to_non_nullable
as bool,completion: freezed == completion ? _self.completion : completion // ignore: cast_nullable_to_non_nullable
as Completer<void>?,
  ));
}

}


/// Adds pattern-matching-related methods to [CompanyDetailEvent].
extension CompanyDetailEventPatterns on CompanyDetailEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CompanyDetailFetchRequested value)?  fetchRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CompanyDetailFetchRequested() when fetchRequested != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CompanyDetailFetchRequested value)  fetchRequested,}){
final _that = this;
switch (_that) {
case CompanyDetailFetchRequested():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CompanyDetailFetchRequested value)?  fetchRequested,}){
final _that = this;
switch (_that) {
case CompanyDetailFetchRequested() when fetchRequested != null:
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
case CompanyDetailFetchRequested() when fetchRequested != null:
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
case CompanyDetailFetchRequested():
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
case CompanyDetailFetchRequested() when fetchRequested != null:
return fetchRequested(_that.isRefresh,_that.completion);case _:
  return null;

}
}

}

/// @nodoc


class CompanyDetailFetchRequested implements CompanyDetailEvent {
  const CompanyDetailFetchRequested({this.isRefresh = false, this.completion});
  

@override@JsonKey() final  bool isRefresh;
@override final  Completer<void>? completion;

/// Create a copy of CompanyDetailEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompanyDetailFetchRequestedCopyWith<CompanyDetailFetchRequested> get copyWith => _$CompanyDetailFetchRequestedCopyWithImpl<CompanyDetailFetchRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CompanyDetailFetchRequested&&(identical(other.isRefresh, isRefresh) || other.isRefresh == isRefresh)&&(identical(other.completion, completion) || other.completion == completion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isRefresh,completion);
}

@override
String toString() {
    return 'CompanyDetailEvent.fetchRequested(isRefresh: $isRefresh, completion: $completion)';
}


}

/// @nodoc
abstract mixin class $CompanyDetailFetchRequestedCopyWith<$Res> implements $CompanyDetailEventCopyWith<$Res> {
  factory $CompanyDetailFetchRequestedCopyWith(CompanyDetailFetchRequested value, $Res Function(CompanyDetailFetchRequested) _then) = _$CompanyDetailFetchRequestedCopyWithImpl;
@override @useResult
$Res call({
 bool isRefresh, Completer<void>? completion
});




}
/// @nodoc
class _$CompanyDetailFetchRequestedCopyWithImpl<$Res>
    implements $CompanyDetailFetchRequestedCopyWith<$Res> {
  _$CompanyDetailFetchRequestedCopyWithImpl(this._self, this._then);

  final CompanyDetailFetchRequested _self;
  final $Res Function(CompanyDetailFetchRequested) _then;

/// Create a copy of CompanyDetailEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isRefresh = null,Object? completion = freezed,}) {
  return _then(CompanyDetailFetchRequested(
isRefresh: null == isRefresh ? _self.isRefresh : isRefresh // ignore: cast_nullable_to_non_nullable
as bool,completion: freezed == completion ? _self.completion : completion // ignore: cast_nullable_to_non_nullable
as Completer<void>?,
  ));
}


}

// dart format on
