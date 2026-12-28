// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'candidate_search_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CandidateSearchEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CandidateSearchEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CandidateSearchEvent()';
}


}

/// @nodoc
class $CandidateSearchEventCopyWith<$Res>  {
$CandidateSearchEventCopyWith(CandidateSearchEvent _, $Res Function(CandidateSearchEvent) __);
}


/// Adds pattern-matching-related methods to [CandidateSearchEvent].
extension CandidateSearchEventPatterns on CandidateSearchEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FetchRequested value)?  fetchRequested,TResult Function( LoadMoreRequested value)?  loadMoreRequested,TResult Function( QueryChanged value)?  queryChanged,TResult Function( FilterApplied value)?  filterApplied,TResult Function( FilterReset value)?  filterReset,TResult Function( BookmarkToggled value)?  bookmarkToggled,TResult Function( BookmarkSynced value)?  bookmarkSynced,TResult Function( BookmarksSynced value)?  bookmarksSynced,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FetchRequested() when fetchRequested != null:
return fetchRequested(_that);case LoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested(_that);case QueryChanged() when queryChanged != null:
return queryChanged(_that);case FilterApplied() when filterApplied != null:
return filterApplied(_that);case FilterReset() when filterReset != null:
return filterReset(_that);case BookmarkToggled() when bookmarkToggled != null:
return bookmarkToggled(_that);case BookmarkSynced() when bookmarkSynced != null:
return bookmarkSynced(_that);case BookmarksSynced() when bookmarksSynced != null:
return bookmarksSynced(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FetchRequested value)  fetchRequested,required TResult Function( LoadMoreRequested value)  loadMoreRequested,required TResult Function( QueryChanged value)  queryChanged,required TResult Function( FilterApplied value)  filterApplied,required TResult Function( FilterReset value)  filterReset,required TResult Function( BookmarkToggled value)  bookmarkToggled,required TResult Function( BookmarkSynced value)  bookmarkSynced,required TResult Function( BookmarksSynced value)  bookmarksSynced,}){
final _that = this;
switch (_that) {
case FetchRequested():
return fetchRequested(_that);case LoadMoreRequested():
return loadMoreRequested(_that);case QueryChanged():
return queryChanged(_that);case FilterApplied():
return filterApplied(_that);case FilterReset():
return filterReset(_that);case BookmarkToggled():
return bookmarkToggled(_that);case BookmarkSynced():
return bookmarkSynced(_that);case BookmarksSynced():
return bookmarksSynced(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FetchRequested value)?  fetchRequested,TResult? Function( LoadMoreRequested value)?  loadMoreRequested,TResult? Function( QueryChanged value)?  queryChanged,TResult? Function( FilterApplied value)?  filterApplied,TResult? Function( FilterReset value)?  filterReset,TResult? Function( BookmarkToggled value)?  bookmarkToggled,TResult? Function( BookmarkSynced value)?  bookmarkSynced,TResult? Function( BookmarksSynced value)?  bookmarksSynced,}){
final _that = this;
switch (_that) {
case FetchRequested() when fetchRequested != null:
return fetchRequested(_that);case LoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested(_that);case QueryChanged() when queryChanged != null:
return queryChanged(_that);case FilterApplied() when filterApplied != null:
return filterApplied(_that);case FilterReset() when filterReset != null:
return filterReset(_that);case BookmarkToggled() when bookmarkToggled != null:
return bookmarkToggled(_that);case BookmarkSynced() when bookmarkSynced != null:
return bookmarkSynced(_that);case BookmarksSynced() when bookmarksSynced != null:
return bookmarksSynced(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool isRefresh,  bool refreshLookups,  Completer<void>? completion)?  fetchRequested,TResult Function()?  loadMoreRequested,TResult Function( String query)?  queryChanged,TResult Function( CandidateSearchFilterEntity filter)?  filterApplied,TResult Function()?  filterReset,TResult Function( String candidateId)?  bookmarkToggled,TResult Function( String candidateId,  bool isSaved)?  bookmarkSynced,TResult Function( Set<String> bookmarkedIds)?  bookmarksSynced,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FetchRequested() when fetchRequested != null:
return fetchRequested(_that.isRefresh,_that.refreshLookups,_that.completion);case LoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested();case QueryChanged() when queryChanged != null:
return queryChanged(_that.query);case FilterApplied() when filterApplied != null:
return filterApplied(_that.filter);case FilterReset() when filterReset != null:
return filterReset();case BookmarkToggled() when bookmarkToggled != null:
return bookmarkToggled(_that.candidateId);case BookmarkSynced() when bookmarkSynced != null:
return bookmarkSynced(_that.candidateId,_that.isSaved);case BookmarksSynced() when bookmarksSynced != null:
return bookmarksSynced(_that.bookmarkedIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool isRefresh,  bool refreshLookups,  Completer<void>? completion)  fetchRequested,required TResult Function()  loadMoreRequested,required TResult Function( String query)  queryChanged,required TResult Function( CandidateSearchFilterEntity filter)  filterApplied,required TResult Function()  filterReset,required TResult Function( String candidateId)  bookmarkToggled,required TResult Function( String candidateId,  bool isSaved)  bookmarkSynced,required TResult Function( Set<String> bookmarkedIds)  bookmarksSynced,}) {final _that = this;
switch (_that) {
case FetchRequested():
return fetchRequested(_that.isRefresh,_that.refreshLookups,_that.completion);case LoadMoreRequested():
return loadMoreRequested();case QueryChanged():
return queryChanged(_that.query);case FilterApplied():
return filterApplied(_that.filter);case FilterReset():
return filterReset();case BookmarkToggled():
return bookmarkToggled(_that.candidateId);case BookmarkSynced():
return bookmarkSynced(_that.candidateId,_that.isSaved);case BookmarksSynced():
return bookmarksSynced(_that.bookmarkedIds);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool isRefresh,  bool refreshLookups,  Completer<void>? completion)?  fetchRequested,TResult? Function()?  loadMoreRequested,TResult? Function( String query)?  queryChanged,TResult? Function( CandidateSearchFilterEntity filter)?  filterApplied,TResult? Function()?  filterReset,TResult? Function( String candidateId)?  bookmarkToggled,TResult? Function( String candidateId,  bool isSaved)?  bookmarkSynced,TResult? Function( Set<String> bookmarkedIds)?  bookmarksSynced,}) {final _that = this;
switch (_that) {
case FetchRequested() when fetchRequested != null:
return fetchRequested(_that.isRefresh,_that.refreshLookups,_that.completion);case LoadMoreRequested() when loadMoreRequested != null:
return loadMoreRequested();case QueryChanged() when queryChanged != null:
return queryChanged(_that.query);case FilterApplied() when filterApplied != null:
return filterApplied(_that.filter);case FilterReset() when filterReset != null:
return filterReset();case BookmarkToggled() when bookmarkToggled != null:
return bookmarkToggled(_that.candidateId);case BookmarkSynced() when bookmarkSynced != null:
return bookmarkSynced(_that.candidateId,_that.isSaved);case BookmarksSynced() when bookmarksSynced != null:
return bookmarksSynced(_that.bookmarkedIds);case _:
  return null;

}
}

}

/// @nodoc


class FetchRequested implements CandidateSearchEvent {
  const FetchRequested({this.isRefresh = false, this.refreshLookups = false, this.completion});
  

@JsonKey() final  bool isRefresh;
@JsonKey() final  bool refreshLookups;
 final  Completer<void>? completion;

/// Create a copy of CandidateSearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FetchRequestedCopyWith<FetchRequested> get copyWith => _$FetchRequestedCopyWithImpl<FetchRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FetchRequested&&(identical(other.isRefresh, isRefresh) || other.isRefresh == isRefresh)&&(identical(other.refreshLookups, refreshLookups) || other.refreshLookups == refreshLookups)&&(identical(other.completion, completion) || other.completion == completion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isRefresh,refreshLookups,completion);
}

@override
String toString() {
    return 'CandidateSearchEvent.fetchRequested(isRefresh: $isRefresh, refreshLookups: $refreshLookups, completion: $completion)';
}


}

/// @nodoc
abstract mixin class $FetchRequestedCopyWith<$Res> implements $CandidateSearchEventCopyWith<$Res> {
  factory $FetchRequestedCopyWith(FetchRequested value, $Res Function(FetchRequested) _then) = _$FetchRequestedCopyWithImpl;
@useResult
$Res call({
 bool isRefresh, bool refreshLookups, Completer<void>? completion
});




}
/// @nodoc
class _$FetchRequestedCopyWithImpl<$Res>
    implements $FetchRequestedCopyWith<$Res> {
  _$FetchRequestedCopyWithImpl(this._self, this._then);

  final FetchRequested _self;
  final $Res Function(FetchRequested) _then;

/// Create a copy of CandidateSearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isRefresh = null,Object? refreshLookups = null,Object? completion = freezed,}) {
  return _then(FetchRequested(
isRefresh: null == isRefresh ? _self.isRefresh : isRefresh // ignore: cast_nullable_to_non_nullable
as bool,refreshLookups: null == refreshLookups ? _self.refreshLookups : refreshLookups // ignore: cast_nullable_to_non_nullable
as bool,completion: freezed == completion ? _self.completion : completion // ignore: cast_nullable_to_non_nullable
as Completer<void>?,
  ));
}


}

/// @nodoc


class LoadMoreRequested implements CandidateSearchEvent {
  const LoadMoreRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadMoreRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CandidateSearchEvent.loadMoreRequested()';
}


}




/// @nodoc


class QueryChanged implements CandidateSearchEvent {
  const QueryChanged(this.query);
  

 final  String query;

/// Create a copy of CandidateSearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QueryChangedCopyWith<QueryChanged> get copyWith => _$QueryChangedCopyWithImpl<QueryChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QueryChanged&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query);
}

@override
String toString() {
    return 'CandidateSearchEvent.queryChanged(query: $query)';
}


}

/// @nodoc
abstract mixin class $QueryChangedCopyWith<$Res> implements $CandidateSearchEventCopyWith<$Res> {
  factory $QueryChangedCopyWith(QueryChanged value, $Res Function(QueryChanged) _then) = _$QueryChangedCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$QueryChangedCopyWithImpl<$Res>
    implements $QueryChangedCopyWith<$Res> {
  _$QueryChangedCopyWithImpl(this._self, this._then);

  final QueryChanged _self;
  final $Res Function(QueryChanged) _then;

/// Create a copy of CandidateSearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(QueryChanged(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class FilterApplied implements CandidateSearchEvent {
  const FilterApplied(this.filter);
  

 final  CandidateSearchFilterEntity filter;

/// Create a copy of CandidateSearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilterAppliedCopyWith<FilterApplied> get copyWith => _$FilterAppliedCopyWithImpl<FilterApplied>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FilterApplied&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filter);
}

@override
String toString() {
    return 'CandidateSearchEvent.filterApplied(filter: $filter)';
}


}

/// @nodoc
abstract mixin class $FilterAppliedCopyWith<$Res> implements $CandidateSearchEventCopyWith<$Res> {
  factory $FilterAppliedCopyWith(FilterApplied value, $Res Function(FilterApplied) _then) = _$FilterAppliedCopyWithImpl;
@useResult
$Res call({
 CandidateSearchFilterEntity filter
});


$CandidateSearchFilterEntityCopyWith<$Res> get filter;

}
/// @nodoc
class _$FilterAppliedCopyWithImpl<$Res>
    implements $FilterAppliedCopyWith<$Res> {
  _$FilterAppliedCopyWithImpl(this._self, this._then);

  final FilterApplied _self;
  final $Res Function(FilterApplied) _then;

/// Create a copy of CandidateSearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filter = null,}) {
  return _then(FilterApplied(
null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as CandidateSearchFilterEntity,
  ));
}

/// Create a copy of CandidateSearchEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateSearchFilterEntityCopyWith<$Res> get filter {
  
  return $CandidateSearchFilterEntityCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}

/// @nodoc


class FilterReset implements CandidateSearchEvent {
  const FilterReset();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FilterReset);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CandidateSearchEvent.filterReset()';
}


}




/// @nodoc


class BookmarkToggled implements CandidateSearchEvent {
  const BookmarkToggled(this.candidateId);
  

 final  String candidateId;

/// Create a copy of CandidateSearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookmarkToggledCopyWith<BookmarkToggled> get copyWith => _$BookmarkToggledCopyWithImpl<BookmarkToggled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookmarkToggled&&(identical(other.candidateId, candidateId) || other.candidateId == candidateId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,candidateId);
}

@override
String toString() {
    return 'CandidateSearchEvent.bookmarkToggled(candidateId: $candidateId)';
}


}

/// @nodoc
abstract mixin class $BookmarkToggledCopyWith<$Res> implements $CandidateSearchEventCopyWith<$Res> {
  factory $BookmarkToggledCopyWith(BookmarkToggled value, $Res Function(BookmarkToggled) _then) = _$BookmarkToggledCopyWithImpl;
@useResult
$Res call({
 String candidateId
});




}
/// @nodoc
class _$BookmarkToggledCopyWithImpl<$Res>
    implements $BookmarkToggledCopyWith<$Res> {
  _$BookmarkToggledCopyWithImpl(this._self, this._then);

  final BookmarkToggled _self;
  final $Res Function(BookmarkToggled) _then;

/// Create a copy of CandidateSearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? candidateId = null,}) {
  return _then(BookmarkToggled(
null == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class BookmarkSynced implements CandidateSearchEvent {
  const BookmarkSynced({required this.candidateId, required this.isSaved});
  

 final  String candidateId;
 final  bool isSaved;

/// Create a copy of CandidateSearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookmarkSyncedCopyWith<BookmarkSynced> get copyWith => _$BookmarkSyncedCopyWithImpl<BookmarkSynced>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookmarkSynced&&(identical(other.candidateId, candidateId) || other.candidateId == candidateId)&&(identical(other.isSaved, isSaved) || other.isSaved == isSaved));
}


@override
int get hashCode {
    return Object.hash(runtimeType,candidateId,isSaved);
}

@override
String toString() {
    return 'CandidateSearchEvent.bookmarkSynced(candidateId: $candidateId, isSaved: $isSaved)';
}


}

/// @nodoc
abstract mixin class $BookmarkSyncedCopyWith<$Res> implements $CandidateSearchEventCopyWith<$Res> {
  factory $BookmarkSyncedCopyWith(BookmarkSynced value, $Res Function(BookmarkSynced) _then) = _$BookmarkSyncedCopyWithImpl;
@useResult
$Res call({
 String candidateId, bool isSaved
});




}
/// @nodoc
class _$BookmarkSyncedCopyWithImpl<$Res>
    implements $BookmarkSyncedCopyWith<$Res> {
  _$BookmarkSyncedCopyWithImpl(this._self, this._then);

  final BookmarkSynced _self;
  final $Res Function(BookmarkSynced) _then;

/// Create a copy of CandidateSearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? candidateId = null,Object? isSaved = null,}) {
  return _then(BookmarkSynced(
candidateId: null == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as String,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class BookmarksSynced implements CandidateSearchEvent {
  const BookmarksSynced( Set<String> bookmarkedIds): _bookmarkedIds = bookmarkedIds;
  

 final  Set<String> _bookmarkedIds;
 Set<String> get bookmarkedIds {
  if (_bookmarkedIds is EqualUnmodifiableSetView) return _bookmarkedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_bookmarkedIds);
}


/// Create a copy of CandidateSearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookmarksSyncedCopyWith<BookmarksSynced> get copyWith => _$BookmarksSyncedCopyWithImpl<BookmarksSynced>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookmarksSynced&&const DeepCollectionEquality().equals(other.bookmarkedIds, _bookmarkedIds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_bookmarkedIds));
}

@override
String toString() {
    return 'CandidateSearchEvent.bookmarksSynced(bookmarkedIds: $bookmarkedIds)';
}


}

/// @nodoc
abstract mixin class $BookmarksSyncedCopyWith<$Res> implements $CandidateSearchEventCopyWith<$Res> {
  factory $BookmarksSyncedCopyWith(BookmarksSynced value, $Res Function(BookmarksSynced) _then) = _$BookmarksSyncedCopyWithImpl;
@useResult
$Res call({
 Set<String> bookmarkedIds
});




}
/// @nodoc
class _$BookmarksSyncedCopyWithImpl<$Res>
    implements $BookmarksSyncedCopyWith<$Res> {
  _$BookmarksSyncedCopyWithImpl(this._self, this._then);

  final BookmarksSynced _self;
  final $Res Function(BookmarksSynced) _then;

/// Create a copy of CandidateSearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? bookmarkedIds = null,}) {
  return _then(BookmarksSynced(
null == bookmarkedIds ? _self._bookmarkedIds : bookmarkedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}


}

// dart format on
