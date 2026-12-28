// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_candidate_document_usecase.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UploadCandidateDocumentParams {

 String get documentType; String get filePath; UploadProgressCallback? get onProgress; RequestCancellation? get cancellation;
/// Create a copy of UploadCandidateDocumentParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UploadCandidateDocumentParamsCopyWith<UploadCandidateDocumentParams> get copyWith => _$UploadCandidateDocumentParamsCopyWithImpl<UploadCandidateDocumentParams>(this as UploadCandidateDocumentParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UploadCandidateDocumentParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadCandidateDocumentParams&&(identical(other.documentType, _this.documentType) || other.documentType == _this.documentType)&&(identical(other.filePath, _this.filePath) || other.filePath == _this.filePath)&&(identical(other.onProgress, _this.onProgress) || other.onProgress == _this.onProgress)&&(identical(other.cancellation, _this.cancellation) || other.cancellation == _this.cancellation));
}


@override
int get hashCode {
  final _this = this as UploadCandidateDocumentParams;
  return Object.hash(runtimeType,_this.documentType,_this.filePath,_this.onProgress,_this.cancellation);
}

@override
String toString() {
  final _this = this as UploadCandidateDocumentParams;
  return 'UploadCandidateDocumentParams(documentType: ${_this.documentType}, filePath: ${_this.filePath}, onProgress: ${_this.onProgress}, cancellation: ${_this.cancellation})';
}


}

/// @nodoc
abstract mixin class $UploadCandidateDocumentParamsCopyWith<$Res>  {
  factory $UploadCandidateDocumentParamsCopyWith(UploadCandidateDocumentParams value, $Res Function(UploadCandidateDocumentParams) _then) = _$UploadCandidateDocumentParamsCopyWithImpl;
@useResult
$Res call({
 String documentType, String filePath, UploadProgressCallback? onProgress, RequestCancellation? cancellation
});




}
/// @nodoc
class _$UploadCandidateDocumentParamsCopyWithImpl<$Res>
    implements $UploadCandidateDocumentParamsCopyWith<$Res> {
  _$UploadCandidateDocumentParamsCopyWithImpl(this._self, this._then);

  final UploadCandidateDocumentParams _self;
  final $Res Function(UploadCandidateDocumentParams) _then;

/// Create a copy of UploadCandidateDocumentParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? documentType = null,Object? filePath = null,Object? onProgress = freezed,Object? cancellation = freezed,}) {
  return _then(UploadCandidateDocumentParams(
documentType: null == documentType ? _self.documentType : documentType // ignore: cast_nullable_to_non_nullable
as String,filePath: null == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String,onProgress: freezed == onProgress ? _self.onProgress : onProgress // ignore: cast_nullable_to_non_nullable
as UploadProgressCallback?,cancellation: freezed == cancellation ? _self.cancellation : cancellation // ignore: cast_nullable_to_non_nullable
as RequestCancellation?,
  ));
}

}


/// Adds pattern-matching-related methods to [UploadCandidateDocumentParams].
extension UploadCandidateDocumentParamsPatterns on UploadCandidateDocumentParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UploadCandidateDocumentParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UploadCandidateDocumentParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UploadCandidateDocumentParams value)  $default,){
final _that = this;
switch (_that) {
case _UploadCandidateDocumentParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UploadCandidateDocumentParams value)?  $default,){
final _that = this;
switch (_that) {
case _UploadCandidateDocumentParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String documentType,  String filePath,  UploadProgressCallback? onProgress,  RequestCancellation? cancellation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UploadCandidateDocumentParams() when $default != null:
return $default(_that.documentType,_that.filePath,_that.onProgress,_that.cancellation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String documentType,  String filePath,  UploadProgressCallback? onProgress,  RequestCancellation? cancellation)  $default,) {final _that = this;
switch (_that) {
case _UploadCandidateDocumentParams():
return $default(_that.documentType,_that.filePath,_that.onProgress,_that.cancellation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String documentType,  String filePath,  UploadProgressCallback? onProgress,  RequestCancellation? cancellation)?  $default,) {final _that = this;
switch (_that) {
case _UploadCandidateDocumentParams() when $default != null:
return $default(_that.documentType,_that.filePath,_that.onProgress,_that.cancellation);case _:
  return null;

}
}

}

/// @nodoc


class _UploadCandidateDocumentParams implements UploadCandidateDocumentParams {
  const _UploadCandidateDocumentParams({required this.documentType, required this.filePath, this.onProgress, this.cancellation});
  

@override final  String documentType;
@override final  String filePath;
@override final  UploadProgressCallback? onProgress;
@override final  RequestCancellation? cancellation;

/// Create a copy of UploadCandidateDocumentParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadCandidateDocumentParamsCopyWith<_UploadCandidateDocumentParams> get copyWith => __$UploadCandidateDocumentParamsCopyWithImpl<_UploadCandidateDocumentParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadCandidateDocumentParams&&(identical(other.documentType, documentType) || other.documentType == documentType)&&(identical(other.filePath, filePath) || other.filePath == filePath)&&(identical(other.onProgress, onProgress) || other.onProgress == onProgress)&&(identical(other.cancellation, cancellation) || other.cancellation == cancellation));
}


@override
int get hashCode {
    return Object.hash(runtimeType,documentType,filePath,onProgress,cancellation);
}

@override
String toString() {
    return 'UploadCandidateDocumentParams(documentType: $documentType, filePath: $filePath, onProgress: $onProgress, cancellation: $cancellation)';
}


}

/// @nodoc
abstract mixin class _$UploadCandidateDocumentParamsCopyWith<$Res> implements $UploadCandidateDocumentParamsCopyWith<$Res> {
  factory _$UploadCandidateDocumentParamsCopyWith(_UploadCandidateDocumentParams value, $Res Function(_UploadCandidateDocumentParams) _then) = __$UploadCandidateDocumentParamsCopyWithImpl;
@override @useResult
$Res call({
 String documentType, String filePath, UploadProgressCallback? onProgress, RequestCancellation? cancellation
});




}
/// @nodoc
class __$UploadCandidateDocumentParamsCopyWithImpl<$Res>
    implements _$UploadCandidateDocumentParamsCopyWith<$Res> {
  __$UploadCandidateDocumentParamsCopyWithImpl(this._self, this._then);

  final _UploadCandidateDocumentParams _self;
  final $Res Function(_UploadCandidateDocumentParams) _then;

/// Create a copy of UploadCandidateDocumentParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? documentType = null,Object? filePath = null,Object? onProgress = freezed,Object? cancellation = freezed,}) {
  return _then(_UploadCandidateDocumentParams(
documentType: null == documentType ? _self.documentType : documentType // ignore: cast_nullable_to_non_nullable
as String,filePath: null == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String,onProgress: freezed == onProgress ? _self.onProgress : onProgress // ignore: cast_nullable_to_non_nullable
as UploadProgressCallback?,cancellation: freezed == cancellation ? _self.cancellation : cancellation // ignore: cast_nullable_to_non_nullable
as RequestCancellation?,
  ));
}


}

// dart format on
