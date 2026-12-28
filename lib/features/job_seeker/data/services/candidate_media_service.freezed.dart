// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'candidate_media_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PickedMediaFile implements DiagnosticableTreeMixin {

 String get filePath; String? get tempFileToDelete;
/// Create a copy of PickedMediaFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PickedMediaFileCopyWith<PickedMediaFile> get copyWith => _$PickedMediaFileCopyWithImpl<PickedMediaFile>(this as PickedMediaFile, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as PickedMediaFile;
  properties
    ..add(DiagnosticsProperty('type', 'PickedMediaFile'))
    ..add(DiagnosticsProperty('filePath', _this.filePath))..add(DiagnosticsProperty('tempFileToDelete', _this.tempFileToDelete));
}

@override
bool operator ==(Object other) {
  final _this = this as PickedMediaFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PickedMediaFile&&(identical(other.filePath, _this.filePath) || other.filePath == _this.filePath)&&(identical(other.tempFileToDelete, _this.tempFileToDelete) || other.tempFileToDelete == _this.tempFileToDelete));
}


@override
int get hashCode {
  final _this = this as PickedMediaFile;
  return Object.hash(runtimeType,_this.filePath,_this.tempFileToDelete);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as PickedMediaFile;
  return 'PickedMediaFile(filePath: ${_this.filePath}, tempFileToDelete: ${_this.tempFileToDelete})';
}


}

/// @nodoc
abstract mixin class $PickedMediaFileCopyWith<$Res>  {
  factory $PickedMediaFileCopyWith(PickedMediaFile value, $Res Function(PickedMediaFile) _then) = _$PickedMediaFileCopyWithImpl;
@useResult
$Res call({
 String filePath, String? tempFileToDelete
});




}
/// @nodoc
class _$PickedMediaFileCopyWithImpl<$Res>
    implements $PickedMediaFileCopyWith<$Res> {
  _$PickedMediaFileCopyWithImpl(this._self, this._then);

  final PickedMediaFile _self;
  final $Res Function(PickedMediaFile) _then;

/// Create a copy of PickedMediaFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filePath = null,Object? tempFileToDelete = freezed,}) {
  return _then(PickedMediaFile(
filePath: null == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String,tempFileToDelete: freezed == tempFileToDelete ? _self.tempFileToDelete : tempFileToDelete // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PickedMediaFile].
extension PickedMediaFilePatterns on PickedMediaFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PickedMediaFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PickedMediaFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PickedMediaFile value)  $default,){
final _that = this;
switch (_that) {
case _PickedMediaFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PickedMediaFile value)?  $default,){
final _that = this;
switch (_that) {
case _PickedMediaFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String filePath,  String? tempFileToDelete)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PickedMediaFile() when $default != null:
return $default(_that.filePath,_that.tempFileToDelete);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String filePath,  String? tempFileToDelete)  $default,) {final _that = this;
switch (_that) {
case _PickedMediaFile():
return $default(_that.filePath,_that.tempFileToDelete);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String filePath,  String? tempFileToDelete)?  $default,) {final _that = this;
switch (_that) {
case _PickedMediaFile() when $default != null:
return $default(_that.filePath,_that.tempFileToDelete);case _:
  return null;

}
}

}

/// @nodoc


class _PickedMediaFile with DiagnosticableTreeMixin implements PickedMediaFile {
  const _PickedMediaFile({required this.filePath, this.tempFileToDelete});
  

@override final  String filePath;
@override final  String? tempFileToDelete;

/// Create a copy of PickedMediaFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PickedMediaFileCopyWith<_PickedMediaFile> get copyWith => __$PickedMediaFileCopyWithImpl<_PickedMediaFile>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'PickedMediaFile'))
    ..add(DiagnosticsProperty('filePath', filePath))..add(DiagnosticsProperty('tempFileToDelete', tempFileToDelete));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PickedMediaFile&&(identical(other.filePath, filePath) || other.filePath == filePath)&&(identical(other.tempFileToDelete, tempFileToDelete) || other.tempFileToDelete == tempFileToDelete));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filePath,tempFileToDelete);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'PickedMediaFile(filePath: $filePath, tempFileToDelete: $tempFileToDelete)';
}


}

/// @nodoc
abstract mixin class _$PickedMediaFileCopyWith<$Res> implements $PickedMediaFileCopyWith<$Res> {
  factory _$PickedMediaFileCopyWith(_PickedMediaFile value, $Res Function(_PickedMediaFile) _then) = __$PickedMediaFileCopyWithImpl;
@override @useResult
$Res call({
 String filePath, String? tempFileToDelete
});




}
/// @nodoc
class __$PickedMediaFileCopyWithImpl<$Res>
    implements _$PickedMediaFileCopyWith<$Res> {
  __$PickedMediaFileCopyWithImpl(this._self, this._then);

  final _PickedMediaFile _self;
  final $Res Function(_PickedMediaFile) _then;

/// Create a copy of PickedMediaFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filePath = null,Object? tempFileToDelete = freezed,}) {
  return _then(_PickedMediaFile(
filePath: null == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String,tempFileToDelete: freezed == tempFileToDelete ? _self.tempFileToDelete : tempFileToDelete // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
