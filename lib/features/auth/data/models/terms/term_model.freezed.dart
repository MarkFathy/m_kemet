// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'term_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TermModel {

 int get id; String get slug; String get title; String get desc; bool get isActive; int get sortOrder;
/// Create a copy of TermModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TermModelCopyWith<TermModel> get copyWith => _$TermModelCopyWithImpl<TermModel>(this as TermModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TermModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TermModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.desc, _this.desc) || other.desc == _this.desc)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder));
}


@override
int get hashCode {
  final _this = this as TermModel;
  return Object.hash(runtimeType,_this.id,_this.slug,_this.title,_this.desc,_this.isActive,_this.sortOrder);
}

@override
String toString() {
  final _this = this as TermModel;
  return 'TermModel(id: ${_this.id}, slug: ${_this.slug}, title: ${_this.title}, desc: ${_this.desc}, isActive: ${_this.isActive}, sortOrder: ${_this.sortOrder})';
}


}

/// @nodoc
abstract mixin class $TermModelCopyWith<$Res>  {
  factory $TermModelCopyWith(TermModel value, $Res Function(TermModel) _then) = _$TermModelCopyWithImpl;
@useResult
$Res call({
 int id, String slug, String title, String desc, bool isActive, int sortOrder
});




}
/// @nodoc
class _$TermModelCopyWithImpl<$Res>
    implements $TermModelCopyWith<$Res> {
  _$TermModelCopyWithImpl(this._self, this._then);

  final TermModel _self;
  final $Res Function(TermModel) _then;

/// Create a copy of TermModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slug = null,Object? title = null,Object? desc = null,Object? isActive = null,Object? sortOrder = null,}) {
  return _then(TermModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,desc: null == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TermModel].
extension TermModelPatterns on TermModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TermModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TermModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TermModel value)  $default,){
final _that = this;
switch (_that) {
case _TermModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TermModel value)?  $default,){
final _that = this;
switch (_that) {
case _TermModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String slug,  String title,  String desc,  bool isActive,  int sortOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TermModel() when $default != null:
return $default(_that.id,_that.slug,_that.title,_that.desc,_that.isActive,_that.sortOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String slug,  String title,  String desc,  bool isActive,  int sortOrder)  $default,) {final _that = this;
switch (_that) {
case _TermModel():
return $default(_that.id,_that.slug,_that.title,_that.desc,_that.isActive,_that.sortOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String slug,  String title,  String desc,  bool isActive,  int sortOrder)?  $default,) {final _that = this;
switch (_that) {
case _TermModel() when $default != null:
return $default(_that.id,_that.slug,_that.title,_that.desc,_that.isActive,_that.sortOrder);case _:
  return null;

}
}

}

/// @nodoc


class _TermModel extends TermModel {
  const _TermModel({required this.id, required this.slug, required this.title, required this.desc, this.isActive = true, this.sortOrder = 0}): super._();
  

@override final  int id;
@override final  String slug;
@override final  String title;
@override final  String desc;
@override@JsonKey() final  bool isActive;
@override@JsonKey() final  int sortOrder;

/// Create a copy of TermModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TermModelCopyWith<_TermModel> get copyWith => __$TermModelCopyWithImpl<_TermModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TermModel&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.desc, desc) || other.desc == desc)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,slug,title,desc,isActive,sortOrder);
}

@override
String toString() {
    return 'TermModel(id: $id, slug: $slug, title: $title, desc: $desc, isActive: $isActive, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class _$TermModelCopyWith<$Res> implements $TermModelCopyWith<$Res> {
  factory _$TermModelCopyWith(_TermModel value, $Res Function(_TermModel) _then) = __$TermModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String slug, String title, String desc, bool isActive, int sortOrder
});




}
/// @nodoc
class __$TermModelCopyWithImpl<$Res>
    implements _$TermModelCopyWith<$Res> {
  __$TermModelCopyWithImpl(this._self, this._then);

  final _TermModel _self;
  final $Res Function(_TermModel) _then;

/// Create a copy of TermModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slug = null,Object? title = null,Object? desc = null,Object? isActive = null,Object? sortOrder = null,}) {
  return _then(_TermModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,desc: null == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
