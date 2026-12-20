// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profession_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfessionEntity {

 int get id; String get name; String? get category;
/// Create a copy of ProfessionEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfessionEntityCopyWith<ProfessionEntity> get copyWith => _$ProfessionEntityCopyWithImpl<ProfessionEntity>(this as ProfessionEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProfessionEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfessionEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.category, _this.category) || other.category == _this.category));
}


@override
int get hashCode {
  final _this = this as ProfessionEntity;
  return Object.hash(runtimeType,_this.id,_this.name,_this.category);
}

@override
String toString() {
  final _this = this as ProfessionEntity;
  return 'ProfessionEntity(id: ${_this.id}, name: ${_this.name}, category: ${_this.category})';
}


}

/// @nodoc
abstract mixin class $ProfessionEntityCopyWith<$Res>  {
  factory $ProfessionEntityCopyWith(ProfessionEntity value, $Res Function(ProfessionEntity) _then) = _$ProfessionEntityCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? category
});




}
/// @nodoc
class _$ProfessionEntityCopyWithImpl<$Res>
    implements $ProfessionEntityCopyWith<$Res> {
  _$ProfessionEntityCopyWithImpl(this._self, this._then);

  final ProfessionEntity _self;
  final $Res Function(ProfessionEntity) _then;

/// Create a copy of ProfessionEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? category = freezed,}) {
  return _then(ProfessionEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfessionEntity].
extension ProfessionEntityPatterns on ProfessionEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfessionEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfessionEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfessionEntity value)  $default,){
final _that = this;
switch (_that) {
case _ProfessionEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfessionEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ProfessionEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfessionEntity() when $default != null:
return $default(_that.id,_that.name,_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? category)  $default,) {final _that = this;
switch (_that) {
case _ProfessionEntity():
return $default(_that.id,_that.name,_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? category)?  $default,) {final _that = this;
switch (_that) {
case _ProfessionEntity() when $default != null:
return $default(_that.id,_that.name,_that.category);case _:
  return null;

}
}

}

/// @nodoc


class _ProfessionEntity implements ProfessionEntity {
  const _ProfessionEntity({required this.id, required this.name, this.category});
  

@override final  int id;
@override final  String name;
@override final  String? category;

/// Create a copy of ProfessionEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfessionEntityCopyWith<_ProfessionEntity> get copyWith => __$ProfessionEntityCopyWithImpl<_ProfessionEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfessionEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,category);
}

@override
String toString() {
    return 'ProfessionEntity(id: $id, name: $name, category: $category)';
}


}

/// @nodoc
abstract mixin class _$ProfessionEntityCopyWith<$Res> implements $ProfessionEntityCopyWith<$Res> {
  factory _$ProfessionEntityCopyWith(_ProfessionEntity value, $Res Function(_ProfessionEntity) _then) = __$ProfessionEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? category
});




}
/// @nodoc
class __$ProfessionEntityCopyWithImpl<$Res>
    implements _$ProfessionEntityCopyWith<$Res> {
  __$ProfessionEntityCopyWithImpl(this._self, this._then);

  final _ProfessionEntity _self;
  final $Res Function(_ProfessionEntity) _then;

/// Create a copy of ProfessionEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? category = freezed,}) {
  return _then(_ProfessionEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
