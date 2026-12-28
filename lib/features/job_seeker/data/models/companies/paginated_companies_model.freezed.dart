// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paginated_companies_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaginatedCompaniesModel {

 List<CompanyListingModel> get companies; int get currentPage; bool get hasMore; int? get lastPage; int? get total;
/// Create a copy of PaginatedCompaniesModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedCompaniesModelCopyWith<PaginatedCompaniesModel> get copyWith => _$PaginatedCompaniesModelCopyWithImpl<PaginatedCompaniesModel>(this as PaginatedCompaniesModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PaginatedCompaniesModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedCompaniesModel&&const DeepCollectionEquality().equals(other.companies, _this.companies)&&(identical(other.currentPage, _this.currentPage) || other.currentPage == _this.currentPage)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.lastPage, _this.lastPage) || other.lastPage == _this.lastPage)&&(identical(other.total, _this.total) || other.total == _this.total));
}


@override
int get hashCode {
  final _this = this as PaginatedCompaniesModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.companies),_this.currentPage,_this.hasMore,_this.lastPage,_this.total);
}

@override
String toString() {
  final _this = this as PaginatedCompaniesModel;
  return 'PaginatedCompaniesModel(companies: ${_this.companies}, currentPage: ${_this.currentPage}, hasMore: ${_this.hasMore}, lastPage: ${_this.lastPage}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $PaginatedCompaniesModelCopyWith<$Res>  {
  factory $PaginatedCompaniesModelCopyWith(PaginatedCompaniesModel value, $Res Function(PaginatedCompaniesModel) _then) = _$PaginatedCompaniesModelCopyWithImpl;
@useResult
$Res call({
 List<CompanyListingModel> companies, int currentPage, bool hasMore, int? lastPage, int? total
});




}
/// @nodoc
class _$PaginatedCompaniesModelCopyWithImpl<$Res>
    implements $PaginatedCompaniesModelCopyWith<$Res> {
  _$PaginatedCompaniesModelCopyWithImpl(this._self, this._then);

  final PaginatedCompaniesModel _self;
  final $Res Function(PaginatedCompaniesModel) _then;

/// Create a copy of PaginatedCompaniesModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? companies = null,Object? currentPage = null,Object? hasMore = null,Object? lastPage = freezed,Object? total = freezed,}) {
  return _then(PaginatedCompaniesModel(
companies: null == companies ? _self.companies : companies // ignore: cast_nullable_to_non_nullable
as List<CompanyListingModel>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,lastPage: freezed == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginatedCompaniesModel].
extension PaginatedCompaniesModelPatterns on PaginatedCompaniesModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginatedCompaniesModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginatedCompaniesModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginatedCompaniesModel value)  $default,){
final _that = this;
switch (_that) {
case _PaginatedCompaniesModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginatedCompaniesModel value)?  $default,){
final _that = this;
switch (_that) {
case _PaginatedCompaniesModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CompanyListingModel> companies,  int currentPage,  bool hasMore,  int? lastPage,  int? total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginatedCompaniesModel() when $default != null:
return $default(_that.companies,_that.currentPage,_that.hasMore,_that.lastPage,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CompanyListingModel> companies,  int currentPage,  bool hasMore,  int? lastPage,  int? total)  $default,) {final _that = this;
switch (_that) {
case _PaginatedCompaniesModel():
return $default(_that.companies,_that.currentPage,_that.hasMore,_that.lastPage,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CompanyListingModel> companies,  int currentPage,  bool hasMore,  int? lastPage,  int? total)?  $default,) {final _that = this;
switch (_that) {
case _PaginatedCompaniesModel() when $default != null:
return $default(_that.companies,_that.currentPage,_that.hasMore,_that.lastPage,_that.total);case _:
  return null;

}
}

}

/// @nodoc


class _PaginatedCompaniesModel extends PaginatedCompaniesModel {
  const _PaginatedCompaniesModel({required  List<CompanyListingModel> companies, required this.currentPage, required this.hasMore, this.lastPage, this.total}): _companies = companies,super._();
  

 final  List<CompanyListingModel> _companies;
@override List<CompanyListingModel> get companies {
  if (_companies is EqualUnmodifiableListView) return _companies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_companies);
}

@override final  int currentPage;
@override final  bool hasMore;
@override final  int? lastPage;
@override final  int? total;

/// Create a copy of PaginatedCompaniesModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginatedCompaniesModelCopyWith<_PaginatedCompaniesModel> get copyWith => __$PaginatedCompaniesModelCopyWithImpl<_PaginatedCompaniesModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginatedCompaniesModel&&const DeepCollectionEquality().equals(other.companies, _companies)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage)&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_companies),currentPage,hasMore,lastPage,total);
}

@override
String toString() {
    return 'PaginatedCompaniesModel(companies: $companies, currentPage: $currentPage, hasMore: $hasMore, lastPage: $lastPage, total: $total)';
}


}

/// @nodoc
abstract mixin class _$PaginatedCompaniesModelCopyWith<$Res> implements $PaginatedCompaniesModelCopyWith<$Res> {
  factory _$PaginatedCompaniesModelCopyWith(_PaginatedCompaniesModel value, $Res Function(_PaginatedCompaniesModel) _then) = __$PaginatedCompaniesModelCopyWithImpl;
@override @useResult
$Res call({
 List<CompanyListingModel> companies, int currentPage, bool hasMore, int? lastPage, int? total
});




}
/// @nodoc
class __$PaginatedCompaniesModelCopyWithImpl<$Res>
    implements _$PaginatedCompaniesModelCopyWith<$Res> {
  __$PaginatedCompaniesModelCopyWithImpl(this._self, this._then);

  final _PaginatedCompaniesModel _self;
  final $Res Function(_PaginatedCompaniesModel) _then;

/// Create a copy of PaginatedCompaniesModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? companies = null,Object? currentPage = null,Object? hasMore = null,Object? lastPage = freezed,Object? total = freezed,}) {
  return _then(_PaginatedCompaniesModel(
companies: null == companies ? _self._companies : companies // ignore: cast_nullable_to_non_nullable
as List<CompanyListingModel>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,lastPage: freezed == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
