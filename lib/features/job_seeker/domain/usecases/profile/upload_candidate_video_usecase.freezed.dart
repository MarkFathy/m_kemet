// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_candidate_video_usecase.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UploadCandidateVideoParams {

 String get filePath; int? get durationSeconds; UploadProgressCallback? get onProgress; RequestCancellation? get cancellation;
/// Create a copy of UploadCandidateVideoParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UploadCandidateVideoParamsCopyWith<UploadCandidateVideoParams> get copyWith => _$UploadCandidateVideoParamsCopyWithImpl<UploadCandidateVideoParams>(this as UploadCandidateVideoParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UploadCandidateVideoParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadCandidateVideoParams&&(identical(other.filePath, _this.filePath) || other.filePath == _this.filePath)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.onProgress, _this.onProgress) || other.onProgress == _this.onProgress)&&(identical(other.cancellation, _this.cancellation) || other.cancellation == _this.cancellation));
}


@override
int get hashCode {
  final _this = this as UploadCandidateVideoParams;
  return Object.hash(runtimeType,_this.filePath,_this.durationSeconds,_this.onProgress,_this.cancellation);
}

@override
String toString() {
  final _this = this as UploadCandidateVideoParams;
  return 'UploadCandidateVideoParams(filePath: ${_this.filePath}, durationSeconds: ${_this.durationSeconds}, onProgress: ${_this.onProgress}, cancellation: ${_this.cancellation})';
}


}

/// @nodoc
abstract mixin class $UploadCandidateVideoParamsCopyWith<$Res>  {
  factory $UploadCandidateVideoParamsCopyWith(UploadCandidateVideoParams value, $Res Function(UploadCandidateVideoParams) _then) = _$UploadCandidateVideoParamsCopyWithImpl;
@useResult
$Res call({
 String filePath, int? durationSeconds, UploadProgressCallback? onProgress, RequestCancellation? cancellation
});




}
/// @nodoc
class _$UploadCandidateVideoParamsCopyWithImpl<$Res>
    implements $UploadCandidateVideoParamsCopyWith<$Res> {
  _$UploadCandidateVideoParamsCopyWithImpl(this._self, this._then);

  final UploadCandidateVideoParams _self;
  final $Res Function(UploadCandidateVideoParams) _then;

/// Create a copy of UploadCandidateVideoParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filePath = null,Object? durationSeconds = freezed,Object? onProgress = freezed,Object? cancellation = freezed,}) {
  return _then(UploadCandidateVideoParams(
filePath: null == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,onProgress: freezed == onProgress ? _self.onProgress : onProgress // ignore: cast_nullable_to_non_nullable
as UploadProgressCallback?,cancellation: freezed == cancellation ? _self.cancellation : cancellation // ignore: cast_nullable_to_non_nullable
as RequestCancellation?,
  ));
}

}


/// Adds pattern-matching-related methods to [UploadCandidateVideoParams].
extension UploadCandidateVideoParamsPatterns on UploadCandidateVideoParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UploadCandidateVideoParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UploadCandidateVideoParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UploadCandidateVideoParams value)  $default,){
final _that = this;
switch (_that) {
case _UploadCandidateVideoParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UploadCandidateVideoParams value)?  $default,){
final _that = this;
switch (_that) {
case _UploadCandidateVideoParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String filePath,  int? durationSeconds,  UploadProgressCallback? onProgress,  RequestCancellation? cancellation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UploadCandidateVideoParams() when $default != null:
return $default(_that.filePath,_that.durationSeconds,_that.onProgress,_that.cancellation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String filePath,  int? durationSeconds,  UploadProgressCallback? onProgress,  RequestCancellation? cancellation)  $default,) {final _that = this;
switch (_that) {
case _UploadCandidateVideoParams():
return $default(_that.filePath,_that.durationSeconds,_that.onProgress,_that.cancellation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String filePath,  int? durationSeconds,  UploadProgressCallback? onProgress,  RequestCancellation? cancellation)?  $default,) {final _that = this;
switch (_that) {
case _UploadCandidateVideoParams() when $default != null:
return $default(_that.filePath,_that.durationSeconds,_that.onProgress,_that.cancellation);case _:
  return null;

}
}

}

/// @nodoc


class _UploadCandidateVideoParams implements UploadCandidateVideoParams {
  const _UploadCandidateVideoParams({required this.filePath, this.durationSeconds, this.onProgress, this.cancellation});
  

@override final  String filePath;
@override final  int? durationSeconds;
@override final  UploadProgressCallback? onProgress;
@override final  RequestCancellation? cancellation;

/// Create a copy of UploadCandidateVideoParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadCandidateVideoParamsCopyWith<_UploadCandidateVideoParams> get copyWith => __$UploadCandidateVideoParamsCopyWithImpl<_UploadCandidateVideoParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadCandidateVideoParams&&(identical(other.filePath, filePath) || other.filePath == filePath)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.onProgress, onProgress) || other.onProgress == onProgress)&&(identical(other.cancellation, cancellation) || other.cancellation == cancellation));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filePath,durationSeconds,onProgress,cancellation);
}

@override
String toString() {
    return 'UploadCandidateVideoParams(filePath: $filePath, durationSeconds: $durationSeconds, onProgress: $onProgress, cancellation: $cancellation)';
}


}

/// @nodoc
abstract mixin class _$UploadCandidateVideoParamsCopyWith<$Res> implements $UploadCandidateVideoParamsCopyWith<$Res> {
  factory _$UploadCandidateVideoParamsCopyWith(_UploadCandidateVideoParams value, $Res Function(_UploadCandidateVideoParams) _then) = __$UploadCandidateVideoParamsCopyWithImpl;
@override @useResult
$Res call({
 String filePath, int? durationSeconds, UploadProgressCallback? onProgress, RequestCancellation? cancellation
});




}
/// @nodoc
class __$UploadCandidateVideoParamsCopyWithImpl<$Res>
    implements _$UploadCandidateVideoParamsCopyWith<$Res> {
  __$UploadCandidateVideoParamsCopyWithImpl(this._self, this._then);

  final _UploadCandidateVideoParams _self;
  final $Res Function(_UploadCandidateVideoParams) _then;

/// Create a copy of UploadCandidateVideoParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filePath = null,Object? durationSeconds = freezed,Object? onProgress = freezed,Object? cancellation = freezed,}) {
  return _then(_UploadCandidateVideoParams(
filePath: null == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,onProgress: freezed == onProgress ? _self.onProgress : onProgress // ignore: cast_nullable_to_non_nullable
as UploadProgressCallback?,cancellation: freezed == cancellation ? _self.cancellation : cancellation // ignore: cast_nullable_to_non_nullable
as RequestCancellation?,
  ));
}


}

// dart format on
