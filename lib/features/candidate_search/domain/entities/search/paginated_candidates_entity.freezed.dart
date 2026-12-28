// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paginated_candidates_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaginatedCandidatesEntity {

 List<CandidateEntity> get candidates; int get currentPage; bool get hasMore; int? get lastPage; int? get total;
/// Create a copy of PaginatedCandidatesEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedCandidatesEntityCopyWith<PaginatedCandidatesEntity> get copyWith => _$PaginatedCandidatesEntityCopyWithImpl<PaginatedCandidatesEntity>(this as PaginatedCandidatesEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PaginatedCandidatesEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedCandidatesEntity&&const DeepCollectionEquality().equals(other.candidates, _this.candidates)&&(identical(other.currentPage, _this.currentPage) || other.currentPage == _this.currentPage)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.lastPage, _this.lastPage) || other.lastPage == _this.lastPage)&&(identical(other.total, _this.total) || other.total == _this.total));
}


@override
int get hashCode {
  final _this = this as PaginatedCandidatesEntity;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.candidates),_this.currentPage,_this.hasMore,_this.lastPage,_this.total);
}

@override
String toString() {
  final _this = this as PaginatedCandidatesEntity;
  return 'PaginatedCandidatesEntity(candidates: ${_this.candidates}, currentPage: ${_this.currentPage}, hasMore: ${_this.hasMore}, lastPage: ${_this.lastPage}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $PaginatedCandidatesEntityCopyWith<$Res>  {
  factory $PaginatedCandidatesEntityCopyWith(PaginatedCandidatesEntity value, $Res Function(PaginatedCandidatesEntity) _then) = _$PaginatedCandidatesEntityCopyWithImpl;
@useResult
$Res call({
 List<CandidateEntity> candidates, int currentPage, bool hasMore, int? lastPage, int? total
});




}
/// @nodoc
class _$PaginatedCandidatesEntityCopyWithImpl<$Res>
    implements $PaginatedCandidatesEntityCopyWith<$Res> {
  _$PaginatedCandidatesEntityCopyWithImpl(this._self, this._then);

  final PaginatedCandidatesEntity _self;
  final $Res Function(PaginatedCandidatesEntity) _then;

/// Create a copy of PaginatedCandidatesEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? candidates = null,Object? currentPage = null,Object? hasMore = null,Object? lastPage = freezed,Object? total = freezed,}) {
  return _then(PaginatedCandidatesEntity(
candidates: null == candidates ? _self.candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<CandidateEntity>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,lastPage: freezed == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginatedCandidatesEntity].
extension PaginatedCandidatesEntityPatterns on PaginatedCandidatesEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginatedCandidatesEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginatedCandidatesEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginatedCandidatesEntity value)  $default,){
final _that = this;
switch (_that) {
case _PaginatedCandidatesEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginatedCandidatesEntity value)?  $default,){
final _that = this;
switch (_that) {
case _PaginatedCandidatesEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CandidateEntity> candidates,  int currentPage,  bool hasMore,  int? lastPage,  int? total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginatedCandidatesEntity() when $default != null:
return $default(_that.candidates,_that.currentPage,_that.hasMore,_that.lastPage,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CandidateEntity> candidates,  int currentPage,  bool hasMore,  int? lastPage,  int? total)  $default,) {final _that = this;
switch (_that) {
case _PaginatedCandidatesEntity():
return $default(_that.candidates,_that.currentPage,_that.hasMore,_that.lastPage,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CandidateEntity> candidates,  int currentPage,  bool hasMore,  int? lastPage,  int? total)?  $default,) {final _that = this;
switch (_that) {
case _PaginatedCandidatesEntity() when $default != null:
return $default(_that.candidates,_that.currentPage,_that.hasMore,_that.lastPage,_that.total);case _:
  return null;

}
}

}

/// @nodoc


class _PaginatedCandidatesEntity implements PaginatedCandidatesEntity {
  const _PaginatedCandidatesEntity({required  List<CandidateEntity> candidates, required this.currentPage, required this.hasMore, this.lastPage, this.total}): _candidates = candidates;
  

 final  List<CandidateEntity> _candidates;
@override List<CandidateEntity> get candidates {
  if (_candidates is EqualUnmodifiableListView) return _candidates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_candidates);
}

@override final  int currentPage;
@override final  bool hasMore;
@override final  int? lastPage;
@override final  int? total;

/// Create a copy of PaginatedCandidatesEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginatedCandidatesEntityCopyWith<_PaginatedCandidatesEntity> get copyWith => __$PaginatedCandidatesEntityCopyWithImpl<_PaginatedCandidatesEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginatedCandidatesEntity&&const DeepCollectionEquality().equals(other.candidates, _candidates)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.lastPage, lastPage) || other.lastPage == lastPage)&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_candidates),currentPage,hasMore,lastPage,total);
}

@override
String toString() {
    return 'PaginatedCandidatesEntity(candidates: $candidates, currentPage: $currentPage, hasMore: $hasMore, lastPage: $lastPage, total: $total)';
}


}

/// @nodoc
abstract mixin class _$PaginatedCandidatesEntityCopyWith<$Res> implements $PaginatedCandidatesEntityCopyWith<$Res> {
  factory _$PaginatedCandidatesEntityCopyWith(_PaginatedCandidatesEntity value, $Res Function(_PaginatedCandidatesEntity) _then) = __$PaginatedCandidatesEntityCopyWithImpl;
@override @useResult
$Res call({
 List<CandidateEntity> candidates, int currentPage, bool hasMore, int? lastPage, int? total
});




}
/// @nodoc
class __$PaginatedCandidatesEntityCopyWithImpl<$Res>
    implements _$PaginatedCandidatesEntityCopyWith<$Res> {
  __$PaginatedCandidatesEntityCopyWithImpl(this._self, this._then);

  final _PaginatedCandidatesEntity _self;
  final $Res Function(_PaginatedCandidatesEntity) _then;

/// Create a copy of PaginatedCandidatesEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? candidates = null,Object? currentPage = null,Object? hasMore = null,Object? lastPage = freezed,Object? total = freezed,}) {
  return _then(_PaginatedCandidatesEntity(
candidates: null == candidates ? _self._candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<CandidateEntity>,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,lastPage: freezed == lastPage ? _self.lastPage : lastPage // ignore: cast_nullable_to_non_nullable
as int?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
