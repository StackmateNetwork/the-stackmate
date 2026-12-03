// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_unlock.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppUnlockState {

 UnlockStatus get status; bool get hasPin; String get pin; List<int> get keyboard; bool get obscure; int get failedAttempts; int get timeoutSeconds;/// The last entry was wrong.
 bool get showError;
/// Create a copy of AppUnlockState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppUnlockStateCopyWith<AppUnlockState> get copyWith => _$AppUnlockStateCopyWithImpl<AppUnlockState>(this as AppUnlockState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppUnlockState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppUnlockState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.hasPin, _this.hasPin) || other.hasPin == _this.hasPin)&&(identical(other.pin, _this.pin) || other.pin == _this.pin)&&const DeepCollectionEquality().equals(other.keyboard, _this.keyboard)&&(identical(other.obscure, _this.obscure) || other.obscure == _this.obscure)&&(identical(other.failedAttempts, _this.failedAttempts) || other.failedAttempts == _this.failedAttempts)&&(identical(other.timeoutSeconds, _this.timeoutSeconds) || other.timeoutSeconds == _this.timeoutSeconds)&&(identical(other.showError, _this.showError) || other.showError == _this.showError));
}


@override
int get hashCode {
  final _this = this as AppUnlockState;
  return Object.hash(runtimeType,_this.status,_this.hasPin,_this.pin,const DeepCollectionEquality().hash(_this.keyboard),_this.obscure,_this.failedAttempts,_this.timeoutSeconds,_this.showError);
}

@override
String toString() {
  final _this = this as AppUnlockState;
  return 'AppUnlockState(status: ${_this.status}, hasPin: ${_this.hasPin}, pin: ${_this.pin}, keyboard: ${_this.keyboard}, obscure: ${_this.obscure}, failedAttempts: ${_this.failedAttempts}, timeoutSeconds: ${_this.timeoutSeconds}, showError: ${_this.showError})';
}


}

/// @nodoc
abstract mixin class $AppUnlockStateCopyWith<$Res>  {
  factory $AppUnlockStateCopyWith(AppUnlockState value, $Res Function(AppUnlockState) _then) = _$AppUnlockStateCopyWithImpl;
@useResult
$Res call({
 UnlockStatus status, bool hasPin, String pin, List<int> keyboard, bool obscure, int failedAttempts, int timeoutSeconds, bool showError
});




}
/// @nodoc
class _$AppUnlockStateCopyWithImpl<$Res>
    implements $AppUnlockStateCopyWith<$Res> {
  _$AppUnlockStateCopyWithImpl(this._self, this._then);

  final AppUnlockState _self;
  final $Res Function(AppUnlockState) _then;

/// Create a copy of AppUnlockState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? hasPin = null,Object? pin = null,Object? keyboard = null,Object? obscure = null,Object? failedAttempts = null,Object? timeoutSeconds = null,Object? showError = null,}) {
  return _then(AppUnlockState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as UnlockStatus,hasPin: null == hasPin ? _self.hasPin : hasPin // ignore: cast_nullable_to_non_nullable
as bool,pin: null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,keyboard: null == keyboard ? _self.keyboard : keyboard // ignore: cast_nullable_to_non_nullable
as List<int>,obscure: null == obscure ? _self.obscure : obscure // ignore: cast_nullable_to_non_nullable
as bool,failedAttempts: null == failedAttempts ? _self.failedAttempts : failedAttempts // ignore: cast_nullable_to_non_nullable
as int,timeoutSeconds: null == timeoutSeconds ? _self.timeoutSeconds : timeoutSeconds // ignore: cast_nullable_to_non_nullable
as int,showError: null == showError ? _self.showError : showError // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AppUnlockState].
extension AppUnlockStatePatterns on AppUnlockState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppUnlockState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppUnlockState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppUnlockState value)  $default,){
final _that = this;
switch (_that) {
case _AppUnlockState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppUnlockState value)?  $default,){
final _that = this;
switch (_that) {
case _AppUnlockState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UnlockStatus status,  bool hasPin,  String pin,  List<int> keyboard,  bool obscure,  int failedAttempts,  int timeoutSeconds,  bool showError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppUnlockState() when $default != null:
return $default(_that.status,_that.hasPin,_that.pin,_that.keyboard,_that.obscure,_that.failedAttempts,_that.timeoutSeconds,_that.showError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UnlockStatus status,  bool hasPin,  String pin,  List<int> keyboard,  bool obscure,  int failedAttempts,  int timeoutSeconds,  bool showError)  $default,) {final _that = this;
switch (_that) {
case _AppUnlockState():
return $default(_that.status,_that.hasPin,_that.pin,_that.keyboard,_that.obscure,_that.failedAttempts,_that.timeoutSeconds,_that.showError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UnlockStatus status,  bool hasPin,  String pin,  List<int> keyboard,  bool obscure,  int failedAttempts,  int timeoutSeconds,  bool showError)?  $default,) {final _that = this;
switch (_that) {
case _AppUnlockState() when $default != null:
return $default(_that.status,_that.hasPin,_that.pin,_that.keyboard,_that.obscure,_that.failedAttempts,_that.timeoutSeconds,_that.showError);case _:
  return null;

}
}

}

/// @nodoc


class _AppUnlockState extends AppUnlockState {
  const _AppUnlockState({this.status = UnlockStatus.checking, this.hasPin = false, this.pin = '',  List<int> keyboard = const [], this.obscure = true, this.failedAttempts = 0, this.timeoutSeconds = 0, this.showError = false}): _keyboard = keyboard,super._();
  

@override@JsonKey() final  UnlockStatus status;
@override@JsonKey() final  bool hasPin;
@override@JsonKey() final  String pin;
 final  List<int> _keyboard;
@override@JsonKey() List<int> get keyboard {
  if (_keyboard is EqualUnmodifiableListView) return _keyboard;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_keyboard);
}

@override@JsonKey() final  bool obscure;
@override@JsonKey() final  int failedAttempts;
@override@JsonKey() final  int timeoutSeconds;
/// The last entry was wrong.
@override@JsonKey() final  bool showError;

/// Create a copy of AppUnlockState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppUnlockStateCopyWith<_AppUnlockState> get copyWith => __$AppUnlockStateCopyWithImpl<_AppUnlockState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppUnlockState&&(identical(other.status, status) || other.status == status)&&(identical(other.hasPin, hasPin) || other.hasPin == hasPin)&&(identical(other.pin, pin) || other.pin == pin)&&const DeepCollectionEquality().equals(other.keyboard, _keyboard)&&(identical(other.obscure, obscure) || other.obscure == obscure)&&(identical(other.failedAttempts, failedAttempts) || other.failedAttempts == failedAttempts)&&(identical(other.timeoutSeconds, timeoutSeconds) || other.timeoutSeconds == timeoutSeconds)&&(identical(other.showError, showError) || other.showError == showError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,hasPin,pin,const DeepCollectionEquality().hash(_keyboard),obscure,failedAttempts,timeoutSeconds,showError);
}

@override
String toString() {
    return 'AppUnlockState(status: $status, hasPin: $hasPin, pin: $pin, keyboard: $keyboard, obscure: $obscure, failedAttempts: $failedAttempts, timeoutSeconds: $timeoutSeconds, showError: $showError)';
}


}

/// @nodoc
abstract mixin class _$AppUnlockStateCopyWith<$Res> implements $AppUnlockStateCopyWith<$Res> {
  factory _$AppUnlockStateCopyWith(_AppUnlockState value, $Res Function(_AppUnlockState) _then) = __$AppUnlockStateCopyWithImpl;
@override @useResult
$Res call({
 UnlockStatus status, bool hasPin, String pin, List<int> keyboard, bool obscure, int failedAttempts, int timeoutSeconds, bool showError
});




}
/// @nodoc
class __$AppUnlockStateCopyWithImpl<$Res>
    implements _$AppUnlockStateCopyWith<$Res> {
  __$AppUnlockStateCopyWithImpl(this._self, this._then);

  final _AppUnlockState _self;
  final $Res Function(_AppUnlockState) _then;

/// Create a copy of AppUnlockState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? hasPin = null,Object? pin = null,Object? keyboard = null,Object? obscure = null,Object? failedAttempts = null,Object? timeoutSeconds = null,Object? showError = null,}) {
  return _then(_AppUnlockState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as UnlockStatus,hasPin: null == hasPin ? _self.hasPin : hasPin // ignore: cast_nullable_to_non_nullable
as bool,pin: null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,keyboard: null == keyboard ? _self._keyboard : keyboard // ignore: cast_nullable_to_non_nullable
as List<int>,obscure: null == obscure ? _self.obscure : obscure // ignore: cast_nullable_to_non_nullable
as bool,failedAttempts: null == failedAttempts ? _self.failedAttempts : failedAttempts // ignore: cast_nullable_to_non_nullable
as int,timeoutSeconds: null == timeoutSeconds ? _self.timeoutSeconds : timeoutSeconds // ignore: cast_nullable_to_non_nullable
as int,showError: null == showError ? _self.showError : showError // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
