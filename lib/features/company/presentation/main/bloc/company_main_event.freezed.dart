// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'company_main_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CompanyMainEvent {

 int get index;
/// Create a copy of CompanyMainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompanyMainEventCopyWith<CompanyMainEvent> get copyWith => _$CompanyMainEventCopyWithImpl<CompanyMainEvent>(this as CompanyMainEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CompanyMainEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompanyMainEvent&&(identical(other.index, _this.index) || other.index == _this.index));
}


@override
int get hashCode {
  final _this = this as CompanyMainEvent;
  return Object.hash(runtimeType,_this.index);
}

@override
String toString() {
  final _this = this as CompanyMainEvent;
  return 'CompanyMainEvent(index: ${_this.index})';
}


}

/// @nodoc
abstract mixin class $CompanyMainEventCopyWith<$Res>  {
  factory $CompanyMainEventCopyWith(CompanyMainEvent value, $Res Function(CompanyMainEvent) _then) = _$CompanyMainEventCopyWithImpl;
@useResult
$Res call({
 int index
});




}
/// @nodoc
class _$CompanyMainEventCopyWithImpl<$Res>
    implements $CompanyMainEventCopyWith<$Res> {
  _$CompanyMainEventCopyWithImpl(this._self, this._then);

  final CompanyMainEvent _self;
  final $Res Function(CompanyMainEvent) _then;

/// Create a copy of CompanyMainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = null,}) {
  return _then(CompanyMainEvent.tabSelected(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CompanyMainEvent].
extension CompanyMainEventPatterns on CompanyMainEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CompanyMainTabSelected value)?  tabSelected,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CompanyMainTabSelected() when tabSelected != null:
return tabSelected(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CompanyMainTabSelected value)  tabSelected,}){
final _that = this;
switch (_that) {
case CompanyMainTabSelected():
return tabSelected(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CompanyMainTabSelected value)?  tabSelected,}){
final _that = this;
switch (_that) {
case CompanyMainTabSelected() when tabSelected != null:
return tabSelected(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int index)?  tabSelected,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CompanyMainTabSelected() when tabSelected != null:
return tabSelected(_that.index);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int index)  tabSelected,}) {final _that = this;
switch (_that) {
case CompanyMainTabSelected():
return tabSelected(_that.index);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int index)?  tabSelected,}) {final _that = this;
switch (_that) {
case CompanyMainTabSelected() when tabSelected != null:
return tabSelected(_that.index);case _:
  return null;

}
}

}

/// @nodoc


class CompanyMainTabSelected implements CompanyMainEvent {
  const CompanyMainTabSelected(this.index);
  

@override final  int index;

/// Create a copy of CompanyMainEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompanyMainTabSelectedCopyWith<CompanyMainTabSelected> get copyWith => _$CompanyMainTabSelectedCopyWithImpl<CompanyMainTabSelected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CompanyMainTabSelected&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode {
    return Object.hash(runtimeType,index);
}

@override
String toString() {
    return 'CompanyMainEvent.tabSelected(index: $index)';
}


}

/// @nodoc
abstract mixin class $CompanyMainTabSelectedCopyWith<$Res> implements $CompanyMainEventCopyWith<$Res> {
  factory $CompanyMainTabSelectedCopyWith(CompanyMainTabSelected value, $Res Function(CompanyMainTabSelected) _then) = _$CompanyMainTabSelectedCopyWithImpl;
@override @useResult
$Res call({
 int index
});




}
/// @nodoc
class _$CompanyMainTabSelectedCopyWithImpl<$Res>
    implements $CompanyMainTabSelectedCopyWith<$Res> {
  _$CompanyMainTabSelectedCopyWithImpl(this._self, this._then);

  final CompanyMainTabSelected _self;
  final $Res Function(CompanyMainTabSelected) _then;

/// Create a copy of CompanyMainEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(CompanyMainTabSelected(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
