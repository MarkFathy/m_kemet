// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paginated_companies_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaginatedCompaniesEntity {

 List<CompanyListingEntity> get companies; int get currentPage; bool get hasMore; int? get lastPage; int? get total;
/// Create a copy of PaginatedCompaniesEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedCompaniesEntityCopyWith<PaginatedCompaniesEntity> get copyWith => _$PaginatedCompaniesEntityCopyWithImpl<PaginatedCompaniesEntity>(this as PaginatedCompaniesEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PaginatedCompaniesEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedCompaniesEntity&&const DeepCollectionEquality().equals(other.companies, _this.companies)&&(identical(other.currentPage, _this.currentPage) || other.currentPage == _this.currentPage)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.lastPage, _this.lastPage) || other.lastPage == _this.lastPage)&&(identical(other.total, _this.total) || other.total == _this.total));
}


@override
int get hashCode {
  final _this = this as PaginatedCompaniesEntity;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.companies),_this.currentPage,_this.hasMore,_this.lastPage,_this.total);
}

@override
String toString() {
  final _this = this as PaginatedCompaniesEntity;
  return 'PaginatedCompaniesEntity(companies: ${_this.companies}, currentPage: ${_this.currentPage}, hasMore: ${_this.hasMore}, lastPage: ${_this.lastPage}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $PaginatedCompaniesEntityCopyWith<$Res>  {
  factory $PaginatedCompaniesEntityCopyWith(PaginatedCompaniesEntity value, $Res Function(PaginatedCompaniesEntity) _then) = _$PaginatedCompaniesEntityCopyWithImpl;
@useResult
$Res call({
 List<CompanyListingEntity> companies, int currentPage, bool hasMore, int? lastPage, int? total
});




}
/// @nodoc
class _$PaginatedCompaniesEntityCopyWithImpl<$Res>
    implements $PaginatedCompaniesEntityCopyWith<$Res> {
  _$PaginatedCompaniesEntityCopyWithImpl(this._self, this._then);

  final PaginatedCompaniesEntity _self;
  final $Res Function(PaginatedCompaniesEntity) _then;

/// Create a copy of PaginatedCompaniesEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? companies = null,Object? currentPage = null,Object? hasMore = null,Object? lastPage = freezed,Object? total = freezed,}) {
  return _then(PaginatedCompaniesEntity(
companies: null == companies ? _self.companies : companies // ignore: cast_nullable_to_non_nullable
as List<CompanyListingEntity>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,lastPage: freezed == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginatedCompaniesEntity].
extension PaginatedCompaniesEntityPatterns on PaginatedCompaniesEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginatedCompaniesEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginatedCompaniesEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginatedCompaniesEntity value)  $default,){
final _that = this;
switch (_that) {
case _PaginatedCompaniesEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginatedCompaniesEntity value)?  $default,){
final _that = this;
switch (_that) {
case _PaginatedCompaniesEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CompanyListingEntity> companies,  int currentPage,  bool hasMore,  int? lastPage,  int? total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginatedCompaniesEntity() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CompanyListingEntity> companies,  int currentPage,  bool hasMore,  int? lastPage,  int? total)  $default,) {final _that = this;
switch (_that) {
case _PaginatedCompaniesEntity():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CompanyListingEntity> companies,  int currentPage,  bool hasMore,  int? lastPage,  int? total)?  $default,) {final _that = this;
switch (_that) {
case _PaginatedCompaniesEntity() when $default != null:
return $default(_that.companies,_that.currentPage,_that.hasMore,_that.lastPage,_that.total);case _:
  return null;

}
}

}

/// @nodoc


class _PaginatedCompaniesEntity implements PaginatedCompaniesEntity {
  const _PaginatedCompaniesEntity({required  List<CompanyListingEntity> companies, required this.currentPage, required this.hasMore, this.lastPage, this.total}): _companies = companies;
  

 final  List<CompanyListingEntity> _companies;
@override List<CompanyListingEntity> get companies {
  if (_companies is EqualUnmodifiableListView) return _companies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_companies);
}

@override final  int currentPage;
@override final  bool hasMore;
@override final  int? lastPage;
@override final  int? total;

/// Create a copy of PaginatedCompaniesEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginatedCompaniesEntityCopyWith<_PaginatedCompaniesEntity> get copyWith => __$PaginatedCompaniesEntityCopyWithImpl<_PaginatedCompaniesEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginatedCompaniesEntity&&const DeepCollectionEquality().equals(other.companies, _companies)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage)&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_companies),currentPage,hasMore,lastPage,total);
}

@override
String toString() {
    return 'PaginatedCompaniesEntity(companies: $companies, currentPage: $currentPage, hasMore: $hasMore, lastPage: $lastPage, total: $total)';
}


}

/// @nodoc
abstract mixin class _$PaginatedCompaniesEntityCopyWith<$Res> implements $PaginatedCompaniesEntityCopyWith<$Res> {
  factory _$PaginatedCompaniesEntityCopyWith(_PaginatedCompaniesEntity value, $Res Function(_PaginatedCompaniesEntity) _then) = __$PaginatedCompaniesEntityCopyWithImpl;
@override @useResult
$Res call({
 List<CompanyListingEntity> companies, int currentPage, bool hasMore, int? lastPage, int? total
});




}
/// @nodoc
class __$PaginatedCompaniesEntityCopyWithImpl<$Res>
    implements _$PaginatedCompaniesEntityCopyWith<$Res> {
  __$PaginatedCompaniesEntityCopyWithImpl(this._self, this._then);

  final _PaginatedCompaniesEntity _self;
  final $Res Function(_PaginatedCompaniesEntity) _then;

/// Create a copy of PaginatedCompaniesEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? companies = null,Object? currentPage = null,Object? hasMore = null,Object? lastPage = freezed,Object? total = freezed,}) {
  return _then(_PaginatedCompaniesEntity(
companies: null == companies ? _self._companies : companies // ignore: cast_nullable_to_non_nullable
as List<CompanyListingEntity>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,lastPage: freezed == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
