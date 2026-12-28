// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'candidate_detail_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CandidateDetailEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CandidateDetailEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CandidateDetailEvent()';
}


}

/// @nodoc
class $CandidateDetailEventCopyWith<$Res>  {
$CandidateDetailEventCopyWith(CandidateDetailEvent _, $Res Function(CandidateDetailEvent) __);
}


/// Adds pattern-matching-related methods to [CandidateDetailEvent].
extension CandidateDetailEventPatterns on CandidateDetailEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CandidateDetailFetchRequested value)?  fetchRequested,TResult Function( CandidateDetailContactRequestSent value)?  contactRequestSent,TResult Function( CandidateDetailBookmarkToggled value)?  bookmarkToggled,TResult Function( CandidateDetailBookmarkSynced value)?  bookmarkSynced,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CandidateDetailFetchRequested() when fetchRequested != null:
return fetchRequested(_that);case CandidateDetailContactRequestSent() when contactRequestSent != null:
return contactRequestSent(_that);case CandidateDetailBookmarkToggled() when bookmarkToggled != null:
return bookmarkToggled(_that);case CandidateDetailBookmarkSynced() when bookmarkSynced != null:
return bookmarkSynced(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CandidateDetailFetchRequested value)  fetchRequested,required TResult Function( CandidateDetailContactRequestSent value)  contactRequestSent,required TResult Function( CandidateDetailBookmarkToggled value)  bookmarkToggled,required TResult Function( CandidateDetailBookmarkSynced value)  bookmarkSynced,}){
final _that = this;
switch (_that) {
case CandidateDetailFetchRequested():
return fetchRequested(_that);case CandidateDetailContactRequestSent():
return contactRequestSent(_that);case CandidateDetailBookmarkToggled():
return bookmarkToggled(_that);case CandidateDetailBookmarkSynced():
return bookmarkSynced(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CandidateDetailFetchRequested value)?  fetchRequested,TResult? Function( CandidateDetailContactRequestSent value)?  contactRequestSent,TResult? Function( CandidateDetailBookmarkToggled value)?  bookmarkToggled,TResult? Function( CandidateDetailBookmarkSynced value)?  bookmarkSynced,}){
final _that = this;
switch (_that) {
case CandidateDetailFetchRequested() when fetchRequested != null:
return fetchRequested(_that);case CandidateDetailContactRequestSent() when contactRequestSent != null:
return contactRequestSent(_that);case CandidateDetailBookmarkToggled() when bookmarkToggled != null:
return bookmarkToggled(_that);case CandidateDetailBookmarkSynced() when bookmarkSynced != null:
return bookmarkSynced(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  fetchRequested,TResult Function()?  contactRequestSent,TResult Function()?  bookmarkToggled,TResult Function( bool isSaved)?  bookmarkSynced,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CandidateDetailFetchRequested() when fetchRequested != null:
return fetchRequested();case CandidateDetailContactRequestSent() when contactRequestSent != null:
return contactRequestSent();case CandidateDetailBookmarkToggled() when bookmarkToggled != null:
return bookmarkToggled();case CandidateDetailBookmarkSynced() when bookmarkSynced != null:
return bookmarkSynced(_that.isSaved);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  fetchRequested,required TResult Function()  contactRequestSent,required TResult Function()  bookmarkToggled,required TResult Function( bool isSaved)  bookmarkSynced,}) {final _that = this;
switch (_that) {
case CandidateDetailFetchRequested():
return fetchRequested();case CandidateDetailContactRequestSent():
return contactRequestSent();case CandidateDetailBookmarkToggled():
return bookmarkToggled();case CandidateDetailBookmarkSynced():
return bookmarkSynced(_that.isSaved);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  fetchRequested,TResult? Function()?  contactRequestSent,TResult? Function()?  bookmarkToggled,TResult? Function( bool isSaved)?  bookmarkSynced,}) {final _that = this;
switch (_that) {
case CandidateDetailFetchRequested() when fetchRequested != null:
return fetchRequested();case CandidateDetailContactRequestSent() when contactRequestSent != null:
return contactRequestSent();case CandidateDetailBookmarkToggled() when bookmarkToggled != null:
return bookmarkToggled();case CandidateDetailBookmarkSynced() when bookmarkSynced != null:
return bookmarkSynced(_that.isSaved);case _:
  return null;

}
}

}

/// @nodoc


class CandidateDetailFetchRequested implements CandidateDetailEvent {
  const CandidateDetailFetchRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CandidateDetailFetchRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CandidateDetailEvent.fetchRequested()';
}


}




/// @nodoc


class CandidateDetailContactRequestSent implements CandidateDetailEvent {
  const CandidateDetailContactRequestSent();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CandidateDetailContactRequestSent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CandidateDetailEvent.contactRequestSent()';
}


}




/// @nodoc


class CandidateDetailBookmarkToggled implements CandidateDetailEvent {
  const CandidateDetailBookmarkToggled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CandidateDetailBookmarkToggled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CandidateDetailEvent.bookmarkToggled()';
}


}




/// @nodoc


class CandidateDetailBookmarkSynced implements CandidateDetailEvent {
  const CandidateDetailBookmarkSynced(this.isSaved);
  

 final  bool isSaved;

/// Create a copy of CandidateDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CandidateDetailBookmarkSyncedCopyWith<CandidateDetailBookmarkSynced> get copyWith => _$CandidateDetailBookmarkSyncedCopyWithImpl<CandidateDetailBookmarkSynced>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CandidateDetailBookmarkSynced&&(identical(other.isSaved, isSaved) || other.isSaved == isSaved));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isSaved);
}

@override
String toString() {
    return 'CandidateDetailEvent.bookmarkSynced(isSaved: $isSaved)';
}


}

/// @nodoc
abstract mixin class $CandidateDetailBookmarkSyncedCopyWith<$Res> implements $CandidateDetailEventCopyWith<$Res> {
  factory $CandidateDetailBookmarkSyncedCopyWith(CandidateDetailBookmarkSynced value, $Res Function(CandidateDetailBookmarkSynced) _then) = _$CandidateDetailBookmarkSyncedCopyWithImpl;
@useResult
$Res call({
 bool isSaved
});




}
/// @nodoc
class _$CandidateDetailBookmarkSyncedCopyWithImpl<$Res>
    implements $CandidateDetailBookmarkSyncedCopyWith<$Res> {
  _$CandidateDetailBookmarkSyncedCopyWithImpl(this._self, this._then);

  final CandidateDetailBookmarkSynced _self;
  final $Res Function(CandidateDetailBookmarkSynced) _then;

/// Create a copy of CandidateDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isSaved = null,}) {
  return _then(CandidateDetailBookmarkSynced(
null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
