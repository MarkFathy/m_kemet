// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'candidate_search_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CandidateSearchState {

 CandidateSearchStatus get status; List<CandidateEntity> get candidates; CandidateSearchFailure? get failure; CandidateSearchFailure? get loadMoreFailure; CandidateSearchFilterEntity get activeFilter; List<CountryEntity> get topCountries; List<ProfessionEntity> get popularProfessions; bool get lookupsLoading; int get currentPage; bool get hasMore; bool get isLoadingMore; int? get totalCandidates;
/// Create a copy of CandidateSearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CandidateSearchStateCopyWith<CandidateSearchState> get copyWith => _$CandidateSearchStateCopyWithImpl<CandidateSearchState>(this as CandidateSearchState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CandidateSearchState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CandidateSearchState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.candidates, _this.candidates)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.loadMoreFailure, _this.loadMoreFailure) || other.loadMoreFailure == _this.loadMoreFailure)&&(identical(other.activeFilter, _this.activeFilter) || other.activeFilter == _this.activeFilter)&&const DeepCollectionEquality().equals(other.topCountries, _this.topCountries)&&const DeepCollectionEquality().equals(other.popularProfessions, _this.popularProfessions)&&(identical(other.lookupsLoading, _this.lookupsLoading) || other.lookupsLoading == _this.lookupsLoading)&&(identical(other.currentPage, _this.currentPage) || other.currentPage == _this.currentPage)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.isLoadingMore, _this.isLoadingMore) || other.isLoadingMore == _this.isLoadingMore)&&(identical(other.totalCandidates, _this.totalCandidates) || other.totalCandidates == _this.totalCandidates));
}


@override
int get hashCode {
  final _this = this as CandidateSearchState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.candidates),_this.failure,_this.loadMoreFailure,_this.activeFilter,const DeepCollectionEquality().hash(_this.topCountries),const DeepCollectionEquality().hash(_this.popularProfessions),_this.lookupsLoading,_this.currentPage,_this.hasMore,_this.isLoadingMore,_this.totalCandidates);
}

@override
String toString() {
  final _this = this as CandidateSearchState;
  return 'CandidateSearchState(status: ${_this.status}, candidates: ${_this.candidates}, failure: ${_this.failure}, loadMoreFailure: ${_this.loadMoreFailure}, activeFilter: ${_this.activeFilter}, topCountries: ${_this.topCountries}, popularProfessions: ${_this.popularProfessions}, lookupsLoading: ${_this.lookupsLoading}, currentPage: ${_this.currentPage}, hasMore: ${_this.hasMore}, isLoadingMore: ${_this.isLoadingMore}, totalCandidates: ${_this.totalCandidates})';
}


}

/// @nodoc
abstract mixin class $CandidateSearchStateCopyWith<$Res>  {
  factory $CandidateSearchStateCopyWith(CandidateSearchState value, $Res Function(CandidateSearchState) _then) = _$CandidateSearchStateCopyWithImpl;
@useResult
$Res call({
 CandidateSearchStatus status, List<CandidateEntity> candidates, CandidateSearchFailure? failure, CandidateSearchFailure? loadMoreFailure, CandidateSearchFilterEntity activeFilter, List<CountryEntity> topCountries, List<ProfessionEntity> popularProfessions, bool lookupsLoading, int currentPage, bool hasMore, bool isLoadingMore, int? totalCandidates
});


$CandidateSearchFailureCopyWith<$Res>? get failure;$CandidateSearchFailureCopyWith<$Res>? get loadMoreFailure;$CandidateSearchFilterEntityCopyWith<$Res> get activeFilter;

}
/// @nodoc
class _$CandidateSearchStateCopyWithImpl<$Res>
    implements $CandidateSearchStateCopyWith<$Res> {
  _$CandidateSearchStateCopyWithImpl(this._self, this._then);

  final CandidateSearchState _self;
  final $Res Function(CandidateSearchState) _then;

/// Create a copy of CandidateSearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? candidates = null,Object? failure = freezed,Object? loadMoreFailure = freezed,Object? activeFilter = null,Object? topCountries = null,Object? popularProfessions = null,Object? lookupsLoading = null,Object? currentPage = null,Object? hasMore = null,Object? isLoadingMore = null,Object? totalCandidates = freezed,}) {
  return _then(CandidateSearchState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CandidateSearchStatus,candidates: null == candidates ? _self.candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<CandidateEntity>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as CandidateSearchFailure?,loadMoreFailure: freezed == loadMoreFailure ? _self.loadMoreFailure : loadMoreFailure // ignore: cast_nullable_to_non_nullable
as CandidateSearchFailure?,activeFilter: null == activeFilter ? _self.activeFilter : activeFilter // ignore: cast_nullable_to_non_nullable
as CandidateSearchFilterEntity,topCountries: null == topCountries ? _self.topCountries : topCountries // ignore: cast_nullable_to_non_nullable
as List<CountryEntity>,popularProfessions: null == popularProfessions ? _self.popularProfessions : popularProfessions // ignore: cast_nullable_to_non_nullable
as List<ProfessionEntity>,lookupsLoading: null == lookupsLoading ? _self.lookupsLoading : lookupsLoading // ignore: cast_nullable_to_non_nullable
as bool,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,totalCandidates: freezed == totalCandidates ? _self.totalCandidates : totalCandidates // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of CandidateSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateSearchFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $CandidateSearchFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}/// Create a copy of CandidateSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateSearchFailureCopyWith<$Res>? get loadMoreFailure {
    if (_self.loadMoreFailure == null) {
    return null;
  }

  return $CandidateSearchFailureCopyWith<$Res>(_self.loadMoreFailure!, (value) {
    return _then(_self.copyWith(loadMoreFailure: value));
  });
}/// Create a copy of CandidateSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateSearchFilterEntityCopyWith<$Res> get activeFilter {
  
  return $CandidateSearchFilterEntityCopyWith<$Res>(_self.activeFilter, (value) {
    return _then(_self.copyWith(activeFilter: value));
  });
}
}


/// Adds pattern-matching-related methods to [CandidateSearchState].
extension CandidateSearchStatePatterns on CandidateSearchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CandidateSearchState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CandidateSearchState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CandidateSearchState value)  $default,){
final _that = this;
switch (_that) {
case _CandidateSearchState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CandidateSearchState value)?  $default,){
final _that = this;
switch (_that) {
case _CandidateSearchState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CandidateSearchStatus status,  List<CandidateEntity> candidates,  CandidateSearchFailure? failure,  CandidateSearchFailure? loadMoreFailure,  CandidateSearchFilterEntity activeFilter,  List<CountryEntity> topCountries,  List<ProfessionEntity> popularProfessions,  bool lookupsLoading,  int currentPage,  bool hasMore,  bool isLoadingMore,  int? totalCandidates)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CandidateSearchState() when $default != null:
return $default(_that.status,_that.candidates,_that.failure,_that.loadMoreFailure,_that.activeFilter,_that.topCountries,_that.popularProfessions,_that.lookupsLoading,_that.currentPage,_that.hasMore,_that.isLoadingMore,_that.totalCandidates);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CandidateSearchStatus status,  List<CandidateEntity> candidates,  CandidateSearchFailure? failure,  CandidateSearchFailure? loadMoreFailure,  CandidateSearchFilterEntity activeFilter,  List<CountryEntity> topCountries,  List<ProfessionEntity> popularProfessions,  bool lookupsLoading,  int currentPage,  bool hasMore,  bool isLoadingMore,  int? totalCandidates)  $default,) {final _that = this;
switch (_that) {
case _CandidateSearchState():
return $default(_that.status,_that.candidates,_that.failure,_that.loadMoreFailure,_that.activeFilter,_that.topCountries,_that.popularProfessions,_that.lookupsLoading,_that.currentPage,_that.hasMore,_that.isLoadingMore,_that.totalCandidates);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CandidateSearchStatus status,  List<CandidateEntity> candidates,  CandidateSearchFailure? failure,  CandidateSearchFailure? loadMoreFailure,  CandidateSearchFilterEntity activeFilter,  List<CountryEntity> topCountries,  List<ProfessionEntity> popularProfessions,  bool lookupsLoading,  int currentPage,  bool hasMore,  bool isLoadingMore,  int? totalCandidates)?  $default,) {final _that = this;
switch (_that) {
case _CandidateSearchState() when $default != null:
return $default(_that.status,_that.candidates,_that.failure,_that.loadMoreFailure,_that.activeFilter,_that.topCountries,_that.popularProfessions,_that.lookupsLoading,_that.currentPage,_that.hasMore,_that.isLoadingMore,_that.totalCandidates);case _:
  return null;

}
}

}

/// @nodoc


class _CandidateSearchState implements CandidateSearchState {
  const _CandidateSearchState({this.status = CandidateSearchStatus.initial,  List<CandidateEntity> candidates = const <CandidateEntity>[], this.failure, this.loadMoreFailure, this.activeFilter = const CandidateSearchFilterEntity(),  List<CountryEntity> topCountries = const <CountryEntity>[],  List<ProfessionEntity> popularProfessions = const <ProfessionEntity>[], this.lookupsLoading = false, this.currentPage = 1, this.hasMore = true, this.isLoadingMore = false, this.totalCandidates}): _candidates = candidates,_topCountries = topCountries,_popularProfessions = popularProfessions;
  

@override@JsonKey() final  CandidateSearchStatus status;
 final  List<CandidateEntity> _candidates;
@override@JsonKey() List<CandidateEntity> get candidates {
  if (_candidates is EqualUnmodifiableListView) return _candidates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_candidates);
}

@override final  CandidateSearchFailure? failure;
@override final  CandidateSearchFailure? loadMoreFailure;
@override@JsonKey() final  CandidateSearchFilterEntity activeFilter;
 final  List<CountryEntity> _topCountries;
@override@JsonKey() List<CountryEntity> get topCountries {
  if (_topCountries is EqualUnmodifiableListView) return _topCountries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topCountries);
}

 final  List<ProfessionEntity> _popularProfessions;
@override@JsonKey() List<ProfessionEntity> get popularProfessions {
  if (_popularProfessions is EqualUnmodifiableListView) return _popularProfessions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_popularProfessions);
}

@override@JsonKey() final  bool lookupsLoading;
@override@JsonKey() final  int currentPage;
@override@JsonKey() final  bool hasMore;
@override@JsonKey() final  bool isLoadingMore;
@override final  int? totalCandidates;

/// Create a copy of CandidateSearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CandidateSearchStateCopyWith<_CandidateSearchState> get copyWith => __$CandidateSearchStateCopyWithImpl<_CandidateSearchState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CandidateSearchState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.candidates, _candidates)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.loadMoreFailure, loadMoreFailure) || other.loadMoreFailure == loadMoreFailure)&&(identical(other.activeFilter, activeFilter) || other.activeFilter == activeFilter)&&const DeepCollectionEquality().equals(other.topCountries, _topCountries)&&const DeepCollectionEquality().equals(other.popularProfessions, _popularProfessions)&&(identical(other.lookupsLoading, lookupsLoading) || other.lookupsLoading == lookupsLoading)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.totalCandidates, totalCandidates) || other.totalCandidates == totalCandidates));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_candidates),failure,loadMoreFailure,activeFilter,const DeepCollectionEquality().hash(_topCountries),const DeepCollectionEquality().hash(_popularProfessions),lookupsLoading,currentPage,hasMore,isLoadingMore,totalCandidates);
}

@override
String toString() {
    return 'CandidateSearchState(status: $status, candidates: $candidates, failure: $failure, loadMoreFailure: $loadMoreFailure, activeFilter: $activeFilter, topCountries: $topCountries, popularProfessions: $popularProfessions, lookupsLoading: $lookupsLoading, currentPage: $currentPage, hasMore: $hasMore, isLoadingMore: $isLoadingMore, totalCandidates: $totalCandidates)';
}


}

/// @nodoc
abstract mixin class _$CandidateSearchStateCopyWith<$Res> implements $CandidateSearchStateCopyWith<$Res> {
  factory _$CandidateSearchStateCopyWith(_CandidateSearchState value, $Res Function(_CandidateSearchState) _then) = __$CandidateSearchStateCopyWithImpl;
@override @useResult
$Res call({
 CandidateSearchStatus status, List<CandidateEntity> candidates, CandidateSearchFailure? failure, CandidateSearchFailure? loadMoreFailure, CandidateSearchFilterEntity activeFilter, List<CountryEntity> topCountries, List<ProfessionEntity> popularProfessions, bool lookupsLoading, int currentPage, bool hasMore, bool isLoadingMore, int? totalCandidates
});


@override $CandidateSearchFailureCopyWith<$Res>? get failure;@override $CandidateSearchFailureCopyWith<$Res>? get loadMoreFailure;@override $CandidateSearchFilterEntityCopyWith<$Res> get activeFilter;

}
/// @nodoc
class __$CandidateSearchStateCopyWithImpl<$Res>
    implements _$CandidateSearchStateCopyWith<$Res> {
  __$CandidateSearchStateCopyWithImpl(this._self, this._then);

  final _CandidateSearchState _self;
  final $Res Function(_CandidateSearchState) _then;

/// Create a copy of CandidateSearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? candidates = null,Object? failure = freezed,Object? loadMoreFailure = freezed,Object? activeFilter = null,Object? topCountries = null,Object? popularProfessions = null,Object? lookupsLoading = null,Object? currentPage = null,Object? hasMore = null,Object? isLoadingMore = null,Object? totalCandidates = freezed,}) {
  return _then(_CandidateSearchState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CandidateSearchStatus,candidates: null == candidates ? _self._candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<CandidateEntity>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as CandidateSearchFailure?,loadMoreFailure: freezed == loadMoreFailure ? _self.loadMoreFailure : loadMoreFailure // ignore: cast_nullable_to_non_nullable
as CandidateSearchFailure?,activeFilter: null == activeFilter ? _self.activeFilter : activeFilter // ignore: cast_nullable_to_non_nullable
as CandidateSearchFilterEntity,topCountries: null == topCountries ? _self._topCountries : topCountries // ignore: cast_nullable_to_non_nullable
as List<CountryEntity>,popularProfessions: null == popularProfessions ? _self._popularProfessions : popularProfessions // ignore: cast_nullable_to_non_nullable
as List<ProfessionEntity>,lookupsLoading: null == lookupsLoading ? _self.lookupsLoading : lookupsLoading // ignore: cast_nullable_to_non_nullable
as bool,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,totalCandidates: freezed == totalCandidates ? _self.totalCandidates : totalCandidates // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of CandidateSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateSearchFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $CandidateSearchFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}/// Create a copy of CandidateSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateSearchFailureCopyWith<$Res>? get loadMoreFailure {
    if (_self.loadMoreFailure == null) {
    return null;
  }

  return $CandidateSearchFailureCopyWith<$Res>(_self.loadMoreFailure!, (value) {
    return _then(_self.copyWith(loadMoreFailure: value));
  });
}/// Create a copy of CandidateSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateSearchFilterEntityCopyWith<$Res> get activeFilter {
  
  return $CandidateSearchFilterEntityCopyWith<$Res>(_self.activeFilter, (value) {
    return _then(_self.copyWith(activeFilter: value));
  });
}
}

// dart format on
