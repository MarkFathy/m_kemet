// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'companies_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CompaniesEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CompaniesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CompaniesEvent()';
}


}

/// @nodoc
class $CompaniesEventCopyWith<$Res>  {
$CompaniesEventCopyWith(CompaniesEvent _, $Res Function(CompaniesEvent) __);
}


/// Adds pattern-matching-related methods to [CompaniesEvent].
extension CompaniesEventPatterns on CompaniesEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CompaniesFetchRequested value)?  fetchRequested,TResult Function( CompaniesLoadMoreRequested value)?  loadMoreRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CompaniesFetchRequested() when fetchRequested != null:
return fetchRequested(_that);case CompaniesLoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CompaniesFetchRequested value)  fetchRequested,required TResult Function( CompaniesLoadMoreRequested value)  loadMoreRequested,}){
final _that = this;
switch (_that) {
case CompaniesFetchRequested():
return fetchRequested(_that);case CompaniesLoadMoreRequested():
return loadMoreRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CompaniesFetchRequested value)?  fetchRequested,TResult? Function( CompaniesLoadMoreRequested value)?  loadMoreRequested,}){
final _that = this;
switch (_that) {
case CompaniesFetchRequested() when fetchRequested != null:
return fetchRequested(_that);case CompaniesLoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool isRefresh,  Completer<void>? completion)?  fetchRequested,TResult Function()?  loadMoreRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CompaniesFetchRequested() when fetchRequested != null:
return fetchRequested(_that.isRefresh,_that.completion);case CompaniesLoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool isRefresh,  Completer<void>? completion)  fetchRequested,required TResult Function()  loadMoreRequested,}) {final _that = this;
switch (_that) {
case CompaniesFetchRequested():
return fetchRequested(_that.isRefresh,_that.completion);case CompaniesLoadMoreRequested():
return loadMoreRequested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool isRefresh,  Completer<void>? completion)?  fetchRequested,TResult? Function()?  loadMoreRequested,}) {final _that = this;
switch (_that) {
case CompaniesFetchRequested() when fetchRequested != null:
return fetchRequested(_that.isRefresh,_that.completion);case CompaniesLoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested();case _:
  return null;

}
}

}

/// @nodoc


class CompaniesFetchRequested implements CompaniesEvent {
  const CompaniesFetchRequested({this.isRefresh = false, this.completion});
  

@JsonKey() final  bool isRefresh;
 final  Completer<void>? completion;

/// Create a copy of CompaniesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompaniesFetchRequestedCopyWith<CompaniesFetchRequested> get copyWith => _$CompaniesFetchRequestedCopyWithImpl<CompaniesFetchRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CompaniesFetchRequested&&(identical(other.isRefresh, isRefresh) || other.isRefresh == isRefresh)&&(identical(other.completion, completion) || other.completion == completion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isRefresh,completion);
}

@override
String toString() {
    return 'CompaniesEvent.fetchRequested(isRefresh: $isRefresh, completion: $completion)';
}


}

/// @nodoc
abstract mixin class $CompaniesFetchRequestedCopyWith<$Res> implements $CompaniesEventCopyWith<$Res> {
  factory $CompaniesFetchRequestedCopyWith(CompaniesFetchRequested value, $Res Function(CompaniesFetchRequested) _then) = _$CompaniesFetchRequestedCopyWithImpl;
@useResult
$Res call({
 bool isRefresh, Completer<void>? completion
});




}
/// @nodoc
class _$CompaniesFetchRequestedCopyWithImpl<$Res>
    implements $CompaniesFetchRequestedCopyWith<$Res> {
  _$CompaniesFetchRequestedCopyWithImpl(this._self, this._then);

  final CompaniesFetchRequested _self;
  final $Res Function(CompaniesFetchRequested) _then;

/// Create a copy of CompaniesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isRefresh = null,Object? completion = freezed,}) {
  return _then(CompaniesFetchRequested(
isRefresh: null == isRefresh ? _self.isRefresh : isRefresh // ignore: cast_nullable_to_non_nullable
as bool,completion: freezed == completion ? _self.completion : completion // ignore: cast_nullable_to_non_nullable
as Completer<void>?,
  ));
}


}

/// @nodoc


class CompaniesLoadMoreRequested implements CompaniesEvent {
  const CompaniesLoadMoreRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CompaniesLoadMoreRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CompaniesEvent.loadMoreRequested()';
}


}




// dart format on
