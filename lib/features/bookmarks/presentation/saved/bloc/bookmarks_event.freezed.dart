// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bookmarks_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookmarksEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookmarksEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BookmarksEvent()';
}


}

/// @nodoc
class $BookmarksEventCopyWith<$Res>  {
$BookmarksEventCopyWith(BookmarksEvent _, $Res Function(BookmarksEvent) __);
}


/// Adds pattern-matching-related methods to [BookmarksEvent].
extension BookmarksEventPatterns on BookmarksEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BookmarksFetchRequested value)?  fetchRequested,TResult Function( BookmarksToggleRequested value)?  toggleRequested,TResult Function( BookmarksSessionReset value)?  sessionReset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BookmarksFetchRequested() when fetchRequested != null:
return fetchRequested(_that);case BookmarksToggleRequested() when toggleRequested != null:
return toggleRequested(_that);case BookmarksSessionReset() when sessionReset != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BookmarksFetchRequested value)  fetchRequested,required TResult Function( BookmarksToggleRequested value)  toggleRequested,required TResult Function( BookmarksSessionReset value)  sessionReset,}){
final _that = this;
switch (_that) {
case BookmarksFetchRequested():
return fetchRequested(_that);case BookmarksToggleRequested():
return toggleRequested(_that);case BookmarksSessionReset():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BookmarksFetchRequested value)?  fetchRequested,TResult? Function( BookmarksToggleRequested value)?  toggleRequested,TResult? Function( BookmarksSessionReset value)?  sessionReset,}){
final _that = this;
switch (_that) {
case BookmarksFetchRequested() when fetchRequested != null:
return fetchRequested(_that);case BookmarksToggleRequested() when toggleRequested != null:
return toggleRequested(_that);case BookmarksSessionReset() when sessionReset != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  fetchRequested,TResult Function( CandidateEntity candidate)?  toggleRequested,TResult Function()?  sessionReset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BookmarksFetchRequested() when fetchRequested != null:
return fetchRequested();case BookmarksToggleRequested() when toggleRequested != null:
return toggleRequested(_that.candidate);case BookmarksSessionReset() when sessionReset != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  fetchRequested,required TResult Function( CandidateEntity candidate)  toggleRequested,required TResult Function()  sessionReset,}) {final _that = this;
switch (_that) {
case BookmarksFetchRequested():
return fetchRequested();case BookmarksToggleRequested():
return toggleRequested(_that.candidate);case BookmarksSessionReset():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  fetchRequested,TResult? Function( CandidateEntity candidate)?  toggleRequested,TResult? Function()?  sessionReset,}) {final _that = this;
switch (_that) {
case BookmarksFetchRequested() when fetchRequested != null:
return fetchRequested();case BookmarksToggleRequested() when toggleRequested != null:
return toggleRequested(_that.candidate);case BookmarksSessionReset() when sessionReset != null:
return sessionReset();case _:
  return null;

}
}

}

/// @nodoc


class BookmarksFetchRequested implements BookmarksEvent {
  const BookmarksFetchRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookmarksFetchRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BookmarksEvent.fetchRequested()';
}


}




/// @nodoc


class BookmarksToggleRequested implements BookmarksEvent {
  const BookmarksToggleRequested(this.candidate);
  

 final  CandidateEntity candidate;

/// Create a copy of BookmarksEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookmarksToggleRequestedCopyWith<BookmarksToggleRequested> get copyWith => _$BookmarksToggleRequestedCopyWithImpl<BookmarksToggleRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookmarksToggleRequested&&(identical(other.candidate, candidate) || other.candidate == candidate));
}


@override
int get hashCode {
    return Object.hash(runtimeType,candidate);
}

@override
String toString() {
    return 'BookmarksEvent.toggleRequested(candidate: $candidate)';
}


}

/// @nodoc
abstract mixin class $BookmarksToggleRequestedCopyWith<$Res> implements $BookmarksEventCopyWith<$Res> {
  factory $BookmarksToggleRequestedCopyWith(BookmarksToggleRequested value, $Res Function(BookmarksToggleRequested) _then) = _$BookmarksToggleRequestedCopyWithImpl;
@useResult
$Res call({
 CandidateEntity candidate
});


$CandidateEntityCopyWith<$Res> get candidate;

}
/// @nodoc
class _$BookmarksToggleRequestedCopyWithImpl<$Res>
    implements $BookmarksToggleRequestedCopyWith<$Res> {
  _$BookmarksToggleRequestedCopyWithImpl(this._self, this._then);

  final BookmarksToggleRequested _self;
  final $Res Function(BookmarksToggleRequested) _then;

/// Create a copy of BookmarksEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? candidate = null,}) {
  return _then(BookmarksToggleRequested(
null == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as CandidateEntity,
  ));
}

/// Create a copy of BookmarksEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateEntityCopyWith<$Res> get candidate {
  
  return $CandidateEntityCopyWith<$Res>(_self.candidate, (value) {
    return _then(_self.copyWith(candidate: value));
  });
}
}

/// @nodoc


class BookmarksSessionReset implements BookmarksEvent {
  const BookmarksSessionReset();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookmarksSessionReset);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BookmarksEvent.sessionReset()';
}


}




// dart format on
