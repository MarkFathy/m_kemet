// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bookmarks_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookmarksState {

 BookmarksStatus get status; List<CandidateEntity> get bookmarkedCandidates; Set<String> get bookmarkedIds; BookmarksFailure? get failure; BookmarksFeedback? get feedback;
/// Create a copy of BookmarksState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookmarksStateCopyWith<BookmarksState> get copyWith => _$BookmarksStateCopyWithImpl<BookmarksState>(this as BookmarksState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookmarksState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookmarksState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.bookmarkedCandidates, _this.bookmarkedCandidates)&&const DeepCollectionEquality().equals(other.bookmarkedIds, _this.bookmarkedIds)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.feedback, _this.feedback) || other.feedback == _this.feedback));
}


@override
int get hashCode {
  final _this = this as BookmarksState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.bookmarkedCandidates),const DeepCollectionEquality().hash(_this.bookmarkedIds),_this.failure,_this.feedback);
}

@override
String toString() {
  final _this = this as BookmarksState;
  return 'BookmarksState(status: ${_this.status}, bookmarkedCandidates: ${_this.bookmarkedCandidates}, bookmarkedIds: ${_this.bookmarkedIds}, failure: ${_this.failure}, feedback: ${_this.feedback})';
}


}

/// @nodoc
abstract mixin class $BookmarksStateCopyWith<$Res>  {
  factory $BookmarksStateCopyWith(BookmarksState value, $Res Function(BookmarksState) _then) = _$BookmarksStateCopyWithImpl;
@useResult
$Res call({
 BookmarksStatus status, List<CandidateEntity> bookmarkedCandidates, Set<String> bookmarkedIds, BookmarksFailure? failure, BookmarksFeedback? feedback
});


$BookmarksFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$BookmarksStateCopyWithImpl<$Res>
    implements $BookmarksStateCopyWith<$Res> {
  _$BookmarksStateCopyWithImpl(this._self, this._then);

  final BookmarksState _self;
  final $Res Function(BookmarksState) _then;

/// Create a copy of BookmarksState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? bookmarkedCandidates = null,Object? bookmarkedIds = null,Object? failure = freezed,Object? feedback = freezed,}) {
  return _then(BookmarksState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookmarksStatus,bookmarkedCandidates: null == bookmarkedCandidates ? _self.bookmarkedCandidates : bookmarkedCandidates // ignore: cast_nullable_to_non_nullable
as List<CandidateEntity>,bookmarkedIds: null == bookmarkedIds ? _self.bookmarkedIds : bookmarkedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as BookmarksFailure?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as BookmarksFeedback?,
  ));
}
/// Create a copy of BookmarksState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookmarksFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $BookmarksFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookmarksState].
extension BookmarksStatePatterns on BookmarksState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookmarksState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookmarksState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookmarksState value)  $default,){
final _that = this;
switch (_that) {
case _BookmarksState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookmarksState value)?  $default,){
final _that = this;
switch (_that) {
case _BookmarksState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BookmarksStatus status,  List<CandidateEntity> bookmarkedCandidates,  Set<String> bookmarkedIds,  BookmarksFailure? failure,  BookmarksFeedback? feedback)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookmarksState() when $default != null:
return $default(_that.status,_that.bookmarkedCandidates,_that.bookmarkedIds,_that.failure,_that.feedback);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BookmarksStatus status,  List<CandidateEntity> bookmarkedCandidates,  Set<String> bookmarkedIds,  BookmarksFailure? failure,  BookmarksFeedback? feedback)  $default,) {final _that = this;
switch (_that) {
case _BookmarksState():
return $default(_that.status,_that.bookmarkedCandidates,_that.bookmarkedIds,_that.failure,_that.feedback);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BookmarksStatus status,  List<CandidateEntity> bookmarkedCandidates,  Set<String> bookmarkedIds,  BookmarksFailure? failure,  BookmarksFeedback? feedback)?  $default,) {final _that = this;
switch (_that) {
case _BookmarksState() when $default != null:
return $default(_that.status,_that.bookmarkedCandidates,_that.bookmarkedIds,_that.failure,_that.feedback);case _:
  return null;

}
}

}

/// @nodoc


class _BookmarksState extends BookmarksState {
  const _BookmarksState({this.status = BookmarksStatus.initial,  List<CandidateEntity> bookmarkedCandidates = const <CandidateEntity>[],  Set<String> bookmarkedIds = const <String>{}, this.failure, this.feedback}): _bookmarkedCandidates = bookmarkedCandidates,_bookmarkedIds = bookmarkedIds,super._();
  

@override@JsonKey() final  BookmarksStatus status;
 final  List<CandidateEntity> _bookmarkedCandidates;
@override@JsonKey() List<CandidateEntity> get bookmarkedCandidates {
  if (_bookmarkedCandidates is EqualUnmodifiableListView) return _bookmarkedCandidates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bookmarkedCandidates);
}

 final  Set<String> _bookmarkedIds;
@override@JsonKey() Set<String> get bookmarkedIds {
  if (_bookmarkedIds is EqualUnmodifiableSetView) return _bookmarkedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_bookmarkedIds);
}

@override final  BookmarksFailure? failure;
@override final  BookmarksFeedback? feedback;

/// Create a copy of BookmarksState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookmarksStateCopyWith<_BookmarksState> get copyWith => __$BookmarksStateCopyWithImpl<_BookmarksState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookmarksState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.bookmarkedCandidates, _bookmarkedCandidates)&&const DeepCollectionEquality().equals(other.bookmarkedIds, _bookmarkedIds)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.feedback, feedback) || other.feedback == feedback));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_bookmarkedCandidates),const DeepCollectionEquality().hash(_bookmarkedIds),failure,feedback);
}

@override
String toString() {
    return 'BookmarksState(status: $status, bookmarkedCandidates: $bookmarkedCandidates, bookmarkedIds: $bookmarkedIds, failure: $failure, feedback: $feedback)';
}


}

/// @nodoc
abstract mixin class _$BookmarksStateCopyWith<$Res> implements $BookmarksStateCopyWith<$Res> {
  factory _$BookmarksStateCopyWith(_BookmarksState value, $Res Function(_BookmarksState) _then) = __$BookmarksStateCopyWithImpl;
@override @useResult
$Res call({
 BookmarksStatus status, List<CandidateEntity> bookmarkedCandidates, Set<String> bookmarkedIds, BookmarksFailure? failure, BookmarksFeedback? feedback
});


@override $BookmarksFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$BookmarksStateCopyWithImpl<$Res>
    implements _$BookmarksStateCopyWith<$Res> {
  __$BookmarksStateCopyWithImpl(this._self, this._then);

  final _BookmarksState _self;
  final $Res Function(_BookmarksState) _then;

/// Create a copy of BookmarksState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? bookmarkedCandidates = null,Object? bookmarkedIds = null,Object? failure = freezed,Object? feedback = freezed,}) {
  return _then(_BookmarksState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookmarksStatus,bookmarkedCandidates: null == bookmarkedCandidates ? _self._bookmarkedCandidates : bookmarkedCandidates // ignore: cast_nullable_to_non_nullable
as List<CandidateEntity>,bookmarkedIds: null == bookmarkedIds ? _self._bookmarkedIds : bookmarkedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as BookmarksFailure?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as BookmarksFeedback?,
  ));
}

/// Create a copy of BookmarksState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookmarksFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $BookmarksFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
