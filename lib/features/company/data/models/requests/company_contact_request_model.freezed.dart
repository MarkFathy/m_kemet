// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'company_contact_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CompanyContactRequestModel {

 int get id; String get name; String get profession; String get status; String get statusLabel; String? get code; String? get requestDate; String? get createdAt; String? get notes; CandidateEntity? get candidate;
/// Create a copy of CompanyContactRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompanyContactRequestModelCopyWith<CompanyContactRequestModel> get copyWith => _$CompanyContactRequestModelCopyWithImpl<CompanyContactRequestModel>(this as CompanyContactRequestModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CompanyContactRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompanyContactRequestModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.profession, _this.profession) || other.profession == _this.profession)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.requestDate, _this.requestDate) || other.requestDate == _this.requestDate)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.candidate, _this.candidate) || other.candidate == _this.candidate));
}


@override
int get hashCode {
  final _this = this as CompanyContactRequestModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.profession,_this.status,_this.statusLabel,_this.code,_this.requestDate,_this.createdAt,_this.notes,_this.candidate);
}

@override
String toString() {
  final _this = this as CompanyContactRequestModel;
  return 'CompanyContactRequestModel(id: ${_this.id}, name: ${_this.name}, profession: ${_this.profession}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, code: ${_this.code}, requestDate: ${_this.requestDate}, createdAt: ${_this.createdAt}, notes: ${_this.notes}, candidate: ${_this.candidate})';
}


}

/// @nodoc
abstract mixin class $CompanyContactRequestModelCopyWith<$Res>  {
  factory $CompanyContactRequestModelCopyWith(CompanyContactRequestModel value, $Res Function(CompanyContactRequestModel) _then) = _$CompanyContactRequestModelCopyWithImpl;
@useResult
$Res call({
 int id, String name, String profession, String status, String statusLabel, String? code, String? requestDate, String? createdAt, String? notes, CandidateEntity? candidate
});


$CandidateEntityCopyWith<$Res>? get candidate;

}
/// @nodoc
class _$CompanyContactRequestModelCopyWithImpl<$Res>
    implements $CompanyContactRequestModelCopyWith<$Res> {
  _$CompanyContactRequestModelCopyWithImpl(this._self, this._then);

  final CompanyContactRequestModel _self;
  final $Res Function(CompanyContactRequestModel) _then;

/// Create a copy of CompanyContactRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? profession = null,Object? status = null,Object? statusLabel = null,Object? code = freezed,Object? requestDate = freezed,Object? createdAt = freezed,Object? notes = freezed,Object? candidate = freezed,}) {
  return _then(CompanyContactRequestModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,profession: null == profession ? _self.profession : profession // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,requestDate: freezed == requestDate ? _self.requestDate : requestDate // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,candidate: freezed == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as CandidateEntity?,
  ));
}
/// Create a copy of CompanyContactRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateEntityCopyWith<$Res>? get candidate {
    if (_self.candidate == null) {
    return null;
  }

  return $CandidateEntityCopyWith<$Res>(_self.candidate!, (value) {
    return _then(_self.copyWith(candidate: value));
  });
}
}


/// Adds pattern-matching-related methods to [CompanyContactRequestModel].
extension CompanyContactRequestModelPatterns on CompanyContactRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CompanyContactRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CompanyContactRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CompanyContactRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _CompanyContactRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CompanyContactRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _CompanyContactRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String profession,  String status,  String statusLabel,  String? code,  String? requestDate,  String? createdAt,  String? notes,  CandidateEntity? candidate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CompanyContactRequestModel() when $default != null:
return $default(_that.id,_that.name,_that.profession,_that.status,_that.statusLabel,_that.code,_that.requestDate,_that.createdAt,_that.notes,_that.candidate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String profession,  String status,  String statusLabel,  String? code,  String? requestDate,  String? createdAt,  String? notes,  CandidateEntity? candidate)  $default,) {final _that = this;
switch (_that) {
case _CompanyContactRequestModel():
return $default(_that.id,_that.name,_that.profession,_that.status,_that.statusLabel,_that.code,_that.requestDate,_that.createdAt,_that.notes,_that.candidate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String profession,  String status,  String statusLabel,  String? code,  String? requestDate,  String? createdAt,  String? notes,  CandidateEntity? candidate)?  $default,) {final _that = this;
switch (_that) {
case _CompanyContactRequestModel() when $default != null:
return $default(_that.id,_that.name,_that.profession,_that.status,_that.statusLabel,_that.code,_that.requestDate,_that.createdAt,_that.notes,_that.candidate);case _:
  return null;

}
}

}

/// @nodoc


class _CompanyContactRequestModel extends CompanyContactRequestModel {
  const _CompanyContactRequestModel({required this.id, required this.name, required this.profession, required this.status, required this.statusLabel, this.code, this.requestDate, this.createdAt, this.notes, this.candidate}): super._();
  

@override final  int id;
@override final  String name;
@override final  String profession;
@override final  String status;
@override final  String statusLabel;
@override final  String? code;
@override final  String? requestDate;
@override final  String? createdAt;
@override final  String? notes;
@override final  CandidateEntity? candidate;

/// Create a copy of CompanyContactRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompanyContactRequestModelCopyWith<_CompanyContactRequestModel> get copyWith => __$CompanyContactRequestModelCopyWithImpl<_CompanyContactRequestModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompanyContactRequestModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.profession, profession) || other.profession == profession)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.code, code) || other.code == code)&&(identical(other.requestDate, requestDate) || other.requestDate == requestDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.candidate, candidate) || other.candidate == candidate));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,profession,status,statusLabel,code,requestDate,createdAt,notes,candidate);
}

@override
String toString() {
    return 'CompanyContactRequestModel(id: $id, name: $name, profession: $profession, status: $status, statusLabel: $statusLabel, code: $code, requestDate: $requestDate, createdAt: $createdAt, notes: $notes, candidate: $candidate)';
}


}

/// @nodoc
abstract mixin class _$CompanyContactRequestModelCopyWith<$Res> implements $CompanyContactRequestModelCopyWith<$Res> {
  factory _$CompanyContactRequestModelCopyWith(_CompanyContactRequestModel value, $Res Function(_CompanyContactRequestModel) _then) = __$CompanyContactRequestModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String profession, String status, String statusLabel, String? code, String? requestDate, String? createdAt, String? notes, CandidateEntity? candidate
});


@override $CandidateEntityCopyWith<$Res>? get candidate;

}
/// @nodoc
class __$CompanyContactRequestModelCopyWithImpl<$Res>
    implements _$CompanyContactRequestModelCopyWith<$Res> {
  __$CompanyContactRequestModelCopyWithImpl(this._self, this._then);

  final _CompanyContactRequestModel _self;
  final $Res Function(_CompanyContactRequestModel) _then;

/// Create a copy of CompanyContactRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? profession = null,Object? status = null,Object? statusLabel = null,Object? code = freezed,Object? requestDate = freezed,Object? createdAt = freezed,Object? notes = freezed,Object? candidate = freezed,}) {
  return _then(_CompanyContactRequestModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,profession: null == profession ? _self.profession : profession // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,requestDate: freezed == requestDate ? _self.requestDate : requestDate // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,candidate: freezed == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as CandidateEntity?,
  ));
}

/// Create a copy of CompanyContactRequestModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateEntityCopyWith<$Res>? get candidate {
    if (_self.candidate == null) {
    return null;
  }

  return $CandidateEntityCopyWith<$Res>(_self.candidate!, (value) {
    return _then(_self.copyWith(candidate: value));
  });
}
}

// dart format on
