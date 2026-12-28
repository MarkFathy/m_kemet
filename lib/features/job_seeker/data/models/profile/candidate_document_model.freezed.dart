// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'candidate_document_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CandidateDocumentModel {

 int get id; String get documentType; String? get filePath; String? get originalName; String? get mimeType; int? get fileSize; String? get fileUrl; bool get isApproved; String? get rejectionReason;
/// Create a copy of CandidateDocumentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CandidateDocumentModelCopyWith<CandidateDocumentModel> get copyWith => _$CandidateDocumentModelCopyWithImpl<CandidateDocumentModel>(this as CandidateDocumentModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CandidateDocumentModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CandidateDocumentModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.documentType, _this.documentType) || other.documentType == _this.documentType)&&(identical(other.filePath, _this.filePath) || other.filePath == _this.filePath)&&(identical(other.originalName, _this.originalName) || other.originalName == _this.originalName)&&(identical(other.mimeType, _this.mimeType) || other.mimeType == _this.mimeType)&&(identical(other.fileSize, _this.fileSize) || other.fileSize == _this.fileSize)&&(identical(other.fileUrl, _this.fileUrl) || other.fileUrl == _this.fileUrl)&&(identical(other.isApproved, _this.isApproved) || other.isApproved == _this.isApproved)&&(identical(other.rejectionReason, _this.rejectionReason) || other.rejectionReason == _this.rejectionReason));
}


@override
int get hashCode {
  final _this = this as CandidateDocumentModel;
  return Object.hash(runtimeType,_this.id,_this.documentType,_this.filePath,_this.originalName,_this.mimeType,_this.fileSize,_this.fileUrl,_this.isApproved,_this.rejectionReason);
}

@override
String toString() {
  final _this = this as CandidateDocumentModel;
  return 'CandidateDocumentModel(id: ${_this.id}, documentType: ${_this.documentType}, filePath: ${_this.filePath}, originalName: ${_this.originalName}, mimeType: ${_this.mimeType}, fileSize: ${_this.fileSize}, fileUrl: ${_this.fileUrl}, isApproved: ${_this.isApproved}, rejectionReason: ${_this.rejectionReason})';
}


}

/// @nodoc
abstract mixin class $CandidateDocumentModelCopyWith<$Res>  {
  factory $CandidateDocumentModelCopyWith(CandidateDocumentModel value, $Res Function(CandidateDocumentModel) _then) = _$CandidateDocumentModelCopyWithImpl;
@useResult
$Res call({
 int id, String documentType, String? filePath, String? originalName, String? mimeType, int? fileSize, String? fileUrl, bool isApproved, String? rejectionReason
});




}
/// @nodoc
class _$CandidateDocumentModelCopyWithImpl<$Res>
    implements $CandidateDocumentModelCopyWith<$Res> {
  _$CandidateDocumentModelCopyWithImpl(this._self, this._then);

  final CandidateDocumentModel _self;
  final $Res Function(CandidateDocumentModel) _then;

/// Create a copy of CandidateDocumentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? documentType = null,Object? filePath = freezed,Object? originalName = freezed,Object? mimeType = freezed,Object? fileSize = freezed,Object? fileUrl = freezed,Object? isApproved = null,Object? rejectionReason = freezed,}) {
  return _then(CandidateDocumentModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,documentType: null == documentType ? _self.documentType : documentType // ignore: cast_nullable_to_non_nullable
as String,filePath: freezed == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String?,originalName: freezed == originalName ? _self.originalName : originalName // ignore: cast_nullable_to_non_nullable
as String?,mimeType: freezed == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String?,fileSize: freezed == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as int?,fileUrl: freezed == fileUrl ? _self.fileUrl : fileUrl // ignore: cast_nullable_to_non_nullable
as String?,isApproved: null == isApproved ? _self.isApproved : isApproved // ignore: cast_nullable_to_non_nullable
as bool,rejectionReason: freezed == rejectionReason ? _self.rejectionReason : rejectionReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CandidateDocumentModel].
extension CandidateDocumentModelPatterns on CandidateDocumentModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CandidateDocumentModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CandidateDocumentModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CandidateDocumentModel value)  $default,){
final _that = this;
switch (_that) {
case _CandidateDocumentModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CandidateDocumentModel value)?  $default,){
final _that = this;
switch (_that) {
case _CandidateDocumentModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String documentType,  String? filePath,  String? originalName,  String? mimeType,  int? fileSize,  String? fileUrl,  bool isApproved,  String? rejectionReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CandidateDocumentModel() when $default != null:
return $default(_that.id,_that.documentType,_that.filePath,_that.originalName,_that.mimeType,_that.fileSize,_that.fileUrl,_that.isApproved,_that.rejectionReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String documentType,  String? filePath,  String? originalName,  String? mimeType,  int? fileSize,  String? fileUrl,  bool isApproved,  String? rejectionReason)  $default,) {final _that = this;
switch (_that) {
case _CandidateDocumentModel():
return $default(_that.id,_that.documentType,_that.filePath,_that.originalName,_that.mimeType,_that.fileSize,_that.fileUrl,_that.isApproved,_that.rejectionReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String documentType,  String? filePath,  String? originalName,  String? mimeType,  int? fileSize,  String? fileUrl,  bool isApproved,  String? rejectionReason)?  $default,) {final _that = this;
switch (_that) {
case _CandidateDocumentModel() when $default != null:
return $default(_that.id,_that.documentType,_that.filePath,_that.originalName,_that.mimeType,_that.fileSize,_that.fileUrl,_that.isApproved,_that.rejectionReason);case _:
  return null;

}
}

}

/// @nodoc


class _CandidateDocumentModel extends CandidateDocumentModel {
  const _CandidateDocumentModel({required this.id, required this.documentType, this.filePath, this.originalName, this.mimeType, this.fileSize, this.fileUrl, this.isApproved = true, this.rejectionReason}): super._();
  

@override final  int id;
@override final  String documentType;
@override final  String? filePath;
@override final  String? originalName;
@override final  String? mimeType;
@override final  int? fileSize;
@override final  String? fileUrl;
@override@JsonKey() final  bool isApproved;
@override final  String? rejectionReason;

/// Create a copy of CandidateDocumentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CandidateDocumentModelCopyWith<_CandidateDocumentModel> get copyWith => __$CandidateDocumentModelCopyWithImpl<_CandidateDocumentModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CandidateDocumentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.documentType, documentType) || other.documentType == documentType)&&(identical(other.filePath, filePath) || other.filePath == filePath)&&(identical(other.originalName, originalName) || other.originalName == originalName)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.fileSize, fileSize) || other.fileSize == fileSize)&&(identical(other.fileUrl, fileUrl) || other.fileUrl == fileUrl)&&(identical(other.isApproved, isApproved) || other.isApproved == isApproved)&&(identical(other.rejectionReason, rejectionReason) || other.rejectionReason == rejectionReason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,documentType,filePath,originalName,mimeType,fileSize,fileUrl,isApproved,rejectionReason);
}

@override
String toString() {
    return 'CandidateDocumentModel(id: $id, documentType: $documentType, filePath: $filePath, originalName: $originalName, mimeType: $mimeType, fileSize: $fileSize, fileUrl: $fileUrl, isApproved: $isApproved, rejectionReason: $rejectionReason)';
}


}

/// @nodoc
abstract mixin class _$CandidateDocumentModelCopyWith<$Res> implements $CandidateDocumentModelCopyWith<$Res> {
  factory _$CandidateDocumentModelCopyWith(_CandidateDocumentModel value, $Res Function(_CandidateDocumentModel) _then) = __$CandidateDocumentModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String documentType, String? filePath, String? originalName, String? mimeType, int? fileSize, String? fileUrl, bool isApproved, String? rejectionReason
});




}
/// @nodoc
class __$CandidateDocumentModelCopyWithImpl<$Res>
    implements _$CandidateDocumentModelCopyWith<$Res> {
  __$CandidateDocumentModelCopyWithImpl(this._self, this._then);

  final _CandidateDocumentModel _self;
  final $Res Function(_CandidateDocumentModel) _then;

/// Create a copy of CandidateDocumentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? documentType = null,Object? filePath = freezed,Object? originalName = freezed,Object? mimeType = freezed,Object? fileSize = freezed,Object? fileUrl = freezed,Object? isApproved = null,Object? rejectionReason = freezed,}) {
  return _then(_CandidateDocumentModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,documentType: null == documentType ? _self.documentType : documentType // ignore: cast_nullable_to_non_nullable
as String,filePath: freezed == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String?,originalName: freezed == originalName ? _self.originalName : originalName // ignore: cast_nullable_to_non_nullable
as String?,mimeType: freezed == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String?,fileSize: freezed == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as int?,fileUrl: freezed == fileUrl ? _self.fileUrl : fileUrl // ignore: cast_nullable_to_non_nullable
as String?,isApproved: null == isApproved ? _self.isApproved : isApproved // ignore: cast_nullable_to_non_nullable
as bool,rejectionReason: freezed == rejectionReason ? _self.rejectionReason : rejectionReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
