// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'legacy_pin.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LegacyPin {

@HiveField(0) String get value;@HiveField(1) int get attemptsLeft;@HiveField(2) int get lastFailure;@HiveField(3) bool get isLocked;@HiveField(4, defaultValue: 0) int get lockouts;
/// Create a copy of LegacyPin
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LegacyPinCopyWith<LegacyPin> get copyWith => _$LegacyPinCopyWithImpl<LegacyPin>(this as LegacyPin, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LegacyPin;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LegacyPin&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.attemptsLeft, _this.attemptsLeft) || other.attemptsLeft == _this.attemptsLeft)&&(identical(other.lastFailure, _this.lastFailure) || other.lastFailure == _this.lastFailure)&&(identical(other.isLocked, _this.isLocked) || other.isLocked == _this.isLocked)&&(identical(other.lockouts, _this.lockouts) || other.lockouts == _this.lockouts));
}


@override
int get hashCode {
  final _this = this as LegacyPin;
  return Object.hash(runtimeType,_this.value,_this.attemptsLeft,_this.lastFailure,_this.isLocked,_this.lockouts);
}

@override
String toString() {
  final _this = this as LegacyPin;
  return 'LegacyPin(value: ${_this.value}, attemptsLeft: ${_this.attemptsLeft}, lastFailure: ${_this.lastFailure}, isLocked: ${_this.isLocked}, lockouts: ${_this.lockouts})';
}


}

/// @nodoc
abstract mixin class $LegacyPinCopyWith<$Res>  {
  factory $LegacyPinCopyWith(LegacyPin value, $Res Function(LegacyPin) _then) = _$LegacyPinCopyWithImpl;
@useResult
$Res call({
@HiveField(0) String value,@HiveField(1) int attemptsLeft,@HiveField(2) int lastFailure,@HiveField(3) bool isLocked,@HiveField(4, defaultValue: 0) int lockouts
});




}
/// @nodoc
class _$LegacyPinCopyWithImpl<$Res>
    implements $LegacyPinCopyWith<$Res> {
  _$LegacyPinCopyWithImpl(this._self, this._then);

  final LegacyPin _self;
  final $Res Function(LegacyPin) _then;

/// Create a copy of LegacyPin
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,Object? attemptsLeft = null,Object? lastFailure = null,Object? isLocked = null,Object? lockouts = null,}) {
  return _then(LegacyPin(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,attemptsLeft: null == attemptsLeft ? _self.attemptsLeft : attemptsLeft // ignore: cast_nullable_to_non_nullable
as int,lastFailure: null == lastFailure ? _self.lastFailure : lastFailure // ignore: cast_nullable_to_non_nullable
as int,isLocked: null == isLocked ? _self.isLocked : isLocked // ignore: cast_nullable_to_non_nullable
as bool,lockouts: null == lockouts ? _self.lockouts : lockouts // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LegacyPin].
extension LegacyPinPatterns on LegacyPin {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LegacyPin value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LegacyPin() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LegacyPin value)  $default,){
final _that = this;
switch (_that) {
case _LegacyPin():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LegacyPin value)?  $default,){
final _that = this;
switch (_that) {
case _LegacyPin() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@HiveField(0)  String value, @HiveField(1)  int attemptsLeft, @HiveField(2)  int lastFailure, @HiveField(3)  bool isLocked, @HiveField(4, defaultValue: 0)  int lockouts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LegacyPin() when $default != null:
return $default(_that.value,_that.attemptsLeft,_that.lastFailure,_that.isLocked,_that.lockouts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@HiveField(0)  String value, @HiveField(1)  int attemptsLeft, @HiveField(2)  int lastFailure, @HiveField(3)  bool isLocked, @HiveField(4, defaultValue: 0)  int lockouts)  $default,) {final _that = this;
switch (_that) {
case _LegacyPin():
return $default(_that.value,_that.attemptsLeft,_that.lastFailure,_that.isLocked,_that.lockouts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@HiveField(0)  String value, @HiveField(1)  int attemptsLeft, @HiveField(2)  int lastFailure, @HiveField(3)  bool isLocked, @HiveField(4, defaultValue: 0)  int lockouts)?  $default,) {final _that = this;
switch (_that) {
case _LegacyPin() when $default != null:
return $default(_that.value,_that.attemptsLeft,_that.lastFailure,_that.isLocked,_that.lockouts);case _:
  return null;

}
}

}

/// @nodoc

@HiveType(typeId: 9, adapterName: 'PinClassAdapter')
class _LegacyPin extends LegacyPin {
  const _LegacyPin({@HiveField(0) required this.value, @HiveField(1) required this.attemptsLeft, @HiveField(2) required this.lastFailure, @HiveField(3) required this.isLocked, @HiveField(4, defaultValue: 0) this.lockouts = 0}): super._();
  

@override@HiveField(0) final  String value;
@override@HiveField(1) final  int attemptsLeft;
@override@HiveField(2) final  int lastFailure;
@override@HiveField(3) final  bool isLocked;
@override@JsonKey()@HiveField(4, defaultValue: 0) final  int lockouts;

/// Create a copy of LegacyPin
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LegacyPinCopyWith<_LegacyPin> get copyWith => __$LegacyPinCopyWithImpl<_LegacyPin>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LegacyPin&&(identical(other.value, value) || other.value == value)&&(identical(other.attemptsLeft, attemptsLeft) || other.attemptsLeft == attemptsLeft)&&(identical(other.lastFailure, lastFailure) || other.lastFailure == lastFailure)&&(identical(other.isLocked, isLocked) || other.isLocked == isLocked)&&(identical(other.lockouts, lockouts) || other.lockouts == lockouts));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value,attemptsLeft,lastFailure,isLocked,lockouts);
}

@override
String toString() {
    return 'LegacyPin(value: $value, attemptsLeft: $attemptsLeft, lastFailure: $lastFailure, isLocked: $isLocked, lockouts: $lockouts)';
}


}

/// @nodoc
abstract mixin class _$LegacyPinCopyWith<$Res> implements $LegacyPinCopyWith<$Res> {
  factory _$LegacyPinCopyWith(_LegacyPin value, $Res Function(_LegacyPin) _then) = __$LegacyPinCopyWithImpl;
@override @useResult
$Res call({
@HiveField(0) String value,@HiveField(1) int attemptsLeft,@HiveField(2) int lastFailure,@HiveField(3) bool isLocked,@HiveField(4, defaultValue: 0) int lockouts
});




}
/// @nodoc
class __$LegacyPinCopyWithImpl<$Res>
    implements _$LegacyPinCopyWith<$Res> {
  __$LegacyPinCopyWithImpl(this._self, this._then);

  final _LegacyPin _self;
  final $Res Function(_LegacyPin) _then;

/// Create a copy of LegacyPin
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,Object? attemptsLeft = null,Object? lastFailure = null,Object? isLocked = null,Object? lockouts = null,}) {
  return _then(_LegacyPin(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,attemptsLeft: null == attemptsLeft ? _self.attemptsLeft : attemptsLeft // ignore: cast_nullable_to_non_nullable
as int,lastFailure: null == lastFailure ? _self.lastFailure : lastFailure // ignore: cast_nullable_to_non_nullable
as int,isLocked: null == isLocked ? _self.isLocked : isLocked // ignore: cast_nullable_to_non_nullable
as bool,lockouts: null == lockouts ? _self.lockouts : lockouts // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
