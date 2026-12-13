// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'company_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CompanyDetailState {

 int get companyId; CompanyListingEntity? get company; CompanyDetailStatus get status; String? get errorMessage;
/// Create a copy of CompanyDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompanyDetailStateCopyWith<CompanyDetailState> get copyWith => _$CompanyDetailStateCopyWithImpl<CompanyDetailState>(this as CompanyDetailState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CompanyDetailState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompanyDetailState&&(identical(other.companyId, _this.companyId) || other.companyId == _this.companyId)&&(identical(other.company, _this.company) || other.company == _this.company)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as CompanyDetailState;
  return Object.hash(runtimeType,_this.companyId,_this.company,_this.status,_this.errorMessage);
}

@override
String toString() {
  final _this = this as CompanyDetailState;
  return 'CompanyDetailState(companyId: ${_this.companyId}, company: ${_this.company}, status: ${_this.status}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $CompanyDetailStateCopyWith<$Res>  {
  factory $CompanyDetailStateCopyWith(CompanyDetailState value, $Res Function(CompanyDetailState) _then) = _$CompanyDetailStateCopyWithImpl;
@useResult
$Res call({
 int companyId, CompanyListingEntity? company, CompanyDetailStatus status, String? errorMessage
});


$CompanyListingEntityCopyWith<$Res>? get company;

}
/// @nodoc
class _$CompanyDetailStateCopyWithImpl<$Res>
    implements $CompanyDetailStateCopyWith<$Res> {
  _$CompanyDetailStateCopyWithImpl(this._self, this._then);

  final CompanyDetailState _self;
  final $Res Function(CompanyDetailState) _then;

/// Create a copy of CompanyDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? companyId = null,Object? company = freezed,Object? status = null,Object? errorMessage = freezed,}) {
  return _then(CompanyDetailState(
companyId: null == companyId ? _self.companyId : companyId // ignore: cast_nullable_to_non_nullable
as int,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as CompanyListingEntity?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CompanyDetailStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of CompanyDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CompanyListingEntityCopyWith<$Res>? get company {
    if (_self.company == null) {
    return null;
  }

  return $CompanyListingEntityCopyWith<$Res>(_self.company!, (value) {
    return _then(_self.copyWith(company: value));
  });
}
}


/// Adds pattern-matching-related methods to [CompanyDetailState].
extension CompanyDetailStatePatterns on CompanyDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CompanyDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CompanyDetailState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CompanyDetailState value)  $default,){
final _that = this;
switch (_that) {
case _CompanyDetailState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CompanyDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _CompanyDetailState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int companyId,  CompanyListingEntity? company,  CompanyDetailStatus status,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CompanyDetailState() when $default != null:
return $default(_that.companyId,_that.company,_that.status,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int companyId,  CompanyListingEntity? company,  CompanyDetailStatus status,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CompanyDetailState():
return $default(_that.companyId,_that.company,_that.status,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int companyId,  CompanyListingEntity? company,  CompanyDetailStatus status,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CompanyDetailState() when $default != null:
return $default(_that.companyId,_that.company,_that.status,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CompanyDetailState implements CompanyDetailState {
  const _CompanyDetailState({required this.companyId, this.company, this.status = CompanyDetailStatus.initial, this.errorMessage});
  

@override final  int companyId;
@override final  CompanyListingEntity? company;
@override@JsonKey() final  CompanyDetailStatus status;
@override final  String? errorMessage;

/// Create a copy of CompanyDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompanyDetailStateCopyWith<_CompanyDetailState> get copyWith => __$CompanyDetailStateCopyWithImpl<_CompanyDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompanyDetailState&&(identical(other.companyId, companyId) || other.companyId == companyId)&&(identical(other.company, company) || other.company == company)&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,companyId,company,status,errorMessage);
}

@override
String toString() {
    return 'CompanyDetailState(companyId: $companyId, company: $company, status: $status, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CompanyDetailStateCopyWith<$Res> implements $CompanyDetailStateCopyWith<$Res> {
  factory _$CompanyDetailStateCopyWith(_CompanyDetailState value, $Res Function(_CompanyDetailState) _then) = __$CompanyDetailStateCopyWithImpl;
@override @useResult
$Res call({
 int companyId, CompanyListingEntity? company, CompanyDetailStatus status, String? errorMessage
});


@override $CompanyListingEntityCopyWith<$Res>? get company;

}
/// @nodoc
class __$CompanyDetailStateCopyWithImpl<$Res>
    implements _$CompanyDetailStateCopyWith<$Res> {
  __$CompanyDetailStateCopyWithImpl(this._self, this._then);

  final _CompanyDetailState _self;
  final $Res Function(_CompanyDetailState) _then;

/// Create a copy of CompanyDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? companyId = null,Object? company = freezed,Object? status = null,Object? errorMessage = freezed,}) {
  return _then(_CompanyDetailState(
companyId: null == companyId ? _self.companyId : companyId // ignore: cast_nullable_to_non_nullable
as int,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as CompanyListingEntity?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CompanyDetailStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of CompanyDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CompanyListingEntityCopyWith<$Res>? get company {
    if (_self.company == null) {
    return null;
  }

  return $CompanyListingEntityCopyWith<$Res>(_self.company!, (value) {
    return _then(_self.copyWith(company: value));
  });
}
}

// dart format on
