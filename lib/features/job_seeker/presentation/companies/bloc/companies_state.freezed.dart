// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'companies_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CompaniesState {

 CompaniesStatus get status; List<CompanyListingEntity> get companies; JobSeekerFailure? get failure; JobSeekerFailure? get loadMoreFailure; int get currentPage; bool get hasMore; bool get isLoadingMore; int? get totalCompanies;
/// Create a copy of CompaniesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompaniesStateCopyWith<CompaniesState> get copyWith => _$CompaniesStateCopyWithImpl<CompaniesState>(this as CompaniesState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CompaniesState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompaniesState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.companies, _this.companies)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.loadMoreFailure, _this.loadMoreFailure) || other.loadMoreFailure == _this.loadMoreFailure)&&(identical(other.currentPage, _this.currentPage) || other.currentPage == _this.currentPage)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.isLoadingMore, _this.isLoadingMore) || other.isLoadingMore == _this.isLoadingMore)&&(identical(other.totalCompanies, _this.totalCompanies) || other.totalCompanies == _this.totalCompanies));
}


@override
int get hashCode {
  final _this = this as CompaniesState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.companies),_this.failure,_this.loadMoreFailure,_this.currentPage,_this.hasMore,_this.isLoadingMore,_this.totalCompanies);
}

@override
String toString() {
  final _this = this as CompaniesState;
  return 'CompaniesState(status: ${_this.status}, companies: ${_this.companies}, failure: ${_this.failure}, loadMoreFailure: ${_this.loadMoreFailure}, currentPage: ${_this.currentPage}, hasMore: ${_this.hasMore}, isLoadingMore: ${_this.isLoadingMore}, totalCompanies: ${_this.totalCompanies})';
}


}

/// @nodoc
abstract mixin class $CompaniesStateCopyWith<$Res>  {
  factory $CompaniesStateCopyWith(CompaniesState value, $Res Function(CompaniesState) _then) = _$CompaniesStateCopyWithImpl;
@useResult
$Res call({
 CompaniesStatus status, List<CompanyListingEntity> companies, JobSeekerFailure? failure, JobSeekerFailure? loadMoreFailure, int currentPage, bool hasMore, bool isLoadingMore, int? totalCompanies
});


$JobSeekerFailureCopyWith<$Res>? get failure;$JobSeekerFailureCopyWith<$Res>? get loadMoreFailure;

}
/// @nodoc
class _$CompaniesStateCopyWithImpl<$Res>
    implements $CompaniesStateCopyWith<$Res> {
  _$CompaniesStateCopyWithImpl(this._self, this._then);

  final CompaniesState _self;
  final $Res Function(CompaniesState) _then;

/// Create a copy of CompaniesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? companies = null,Object? failure = freezed,Object? loadMoreFailure = freezed,Object? currentPage = null,Object? hasMore = null,Object? isLoadingMore = null,Object? totalCompanies = freezed,}) {
  return _then(CompaniesState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CompaniesStatus,companies: null == companies ? _self.companies : companies // ignore: cast_nullable_to_non_nullable
as List<CompanyListingEntity>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as JobSeekerFailure?,loadMoreFailure: freezed == loadMoreFailure ? _self.loadMoreFailure : loadMoreFailure // ignore: cast_nullable_to_non_nullable
as JobSeekerFailure?,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,totalCompanies: freezed == totalCompanies ? _self.totalCompanies : totalCompanies // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of CompaniesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JobSeekerFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $JobSeekerFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}/// Create a copy of CompaniesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JobSeekerFailureCopyWith<$Res>? get loadMoreFailure {
    if (_self.loadMoreFailure == null) {
    return null;
  }

  return $JobSeekerFailureCopyWith<$Res>(_self.loadMoreFailure!, (value) {
    return _then(_self.copyWith(loadMoreFailure: value));
  });
}
}


/// Adds pattern-matching-related methods to [CompaniesState].
extension CompaniesStatePatterns on CompaniesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CompaniesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CompaniesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CompaniesState value)  $default,){
final _that = this;
switch (_that) {
case _CompaniesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CompaniesState value)?  $default,){
final _that = this;
switch (_that) {
case _CompaniesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CompaniesStatus status,  List<CompanyListingEntity> companies,  JobSeekerFailure? failure,  JobSeekerFailure? loadMoreFailure,  int currentPage,  bool hasMore,  bool isLoadingMore,  int? totalCompanies)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CompaniesState() when $default != null:
return $default(_that.status,_that.companies,_that.failure,_that.loadMoreFailure,_that.currentPage,_that.hasMore,_that.isLoadingMore,_that.totalCompanies);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CompaniesStatus status,  List<CompanyListingEntity> companies,  JobSeekerFailure? failure,  JobSeekerFailure? loadMoreFailure,  int currentPage,  bool hasMore,  bool isLoadingMore,  int? totalCompanies)  $default,) {final _that = this;
switch (_that) {
case _CompaniesState():
return $default(_that.status,_that.companies,_that.failure,_that.loadMoreFailure,_that.currentPage,_that.hasMore,_that.isLoadingMore,_that.totalCompanies);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CompaniesStatus status,  List<CompanyListingEntity> companies,  JobSeekerFailure? failure,  JobSeekerFailure? loadMoreFailure,  int currentPage,  bool hasMore,  bool isLoadingMore,  int? totalCompanies)?  $default,) {final _that = this;
switch (_that) {
case _CompaniesState() when $default != null:
return $default(_that.status,_that.companies,_that.failure,_that.loadMoreFailure,_that.currentPage,_that.hasMore,_that.isLoadingMore,_that.totalCompanies);case _:
  return null;

}
}

}

/// @nodoc


class _CompaniesState implements CompaniesState {
  const _CompaniesState({this.status = CompaniesStatus.initial,  List<CompanyListingEntity> companies = const <CompanyListingEntity>[], this.failure, this.loadMoreFailure, this.currentPage = 1, this.hasMore = true, this.isLoadingMore = false, this.totalCompanies}): _companies = companies;
  

@override@JsonKey() final  CompaniesStatus status;
 final  List<CompanyListingEntity> _companies;
@override@JsonKey() List<CompanyListingEntity> get companies {
  if (_companies is EqualUnmodifiableListView) return _companies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_companies);
}

@override final  JobSeekerFailure? failure;
@override final  JobSeekerFailure? loadMoreFailure;
@override@JsonKey() final  int currentPage;
@override@JsonKey() final  bool hasMore;
@override@JsonKey() final  bool isLoadingMore;
@override final  int? totalCompanies;

/// Create a copy of CompaniesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompaniesStateCopyWith<_CompaniesState> get copyWith => __$CompaniesStateCopyWithImpl<_CompaniesState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompaniesState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.companies, _companies)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.loadMoreFailure, loadMoreFailure) || other.loadMoreFailure == loadMoreFailure)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.totalCompanies, totalCompanies) || other.totalCompanies == totalCompanies));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_companies),failure,loadMoreFailure,currentPage,hasMore,isLoadingMore,totalCompanies);
}

@override
String toString() {
    return 'CompaniesState(status: $status, companies: $companies, failure: $failure, loadMoreFailure: $loadMoreFailure, currentPage: $currentPage, hasMore: $hasMore, isLoadingMore: $isLoadingMore, totalCompanies: $totalCompanies)';
}


}

/// @nodoc
abstract mixin class _$CompaniesStateCopyWith<$Res> implements $CompaniesStateCopyWith<$Res> {
  factory _$CompaniesStateCopyWith(_CompaniesState value, $Res Function(_CompaniesState) _then) = __$CompaniesStateCopyWithImpl;
@override @useResult
$Res call({
 CompaniesStatus status, List<CompanyListingEntity> companies, JobSeekerFailure? failure, JobSeekerFailure? loadMoreFailure, int currentPage, bool hasMore, bool isLoadingMore, int? totalCompanies
});


@override $JobSeekerFailureCopyWith<$Res>? get failure;@override $JobSeekerFailureCopyWith<$Res>? get loadMoreFailure;

}
/// @nodoc
class __$CompaniesStateCopyWithImpl<$Res>
    implements _$CompaniesStateCopyWith<$Res> {
  __$CompaniesStateCopyWithImpl(this._self, this._then);

  final _CompaniesState _self;
  final $Res Function(_CompaniesState) _then;

/// Create a copy of CompaniesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? companies = null,Object? failure = freezed,Object? loadMoreFailure = freezed,Object? currentPage = null,Object? hasMore = null,Object? isLoadingMore = null,Object? totalCompanies = freezed,}) {
  return _then(_CompaniesState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CompaniesStatus,companies: null == companies ? _self._companies : companies // ignore: cast_nullable_to_non_nullable
as List<CompanyListingEntity>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as JobSeekerFailure?,loadMoreFailure: freezed == loadMoreFailure ? _self.loadMoreFailure : loadMoreFailure // ignore: cast_nullable_to_non_nullable
as JobSeekerFailure?,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,totalCompanies: freezed == totalCompanies ? _self.totalCompanies : totalCompanies // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of CompaniesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JobSeekerFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $JobSeekerFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}/// Create a copy of CompaniesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JobSeekerFailureCopyWith<$Res>? get loadMoreFailure {
    if (_self.loadMoreFailure == null) {
    return null;
  }

  return $JobSeekerFailureCopyWith<$Res>(_self.loadMoreFailure!, (value) {
    return _then(_self.copyWith(loadMoreFailure: value));
  });
}
}

// dart format on
