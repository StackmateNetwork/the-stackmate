// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pin_setting.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PinSettingState {

 PinSettingStatus get status; bool get hasPin; String get pin; String get confirmation; List<int> get keyboard; bool get obscure; int get failedAttempts; int get timeoutSeconds; bool get showError; bool get showMismatch; String get error;
/// Create a copy of PinSettingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PinSettingStateCopyWith<PinSettingState> get copyWith => _$PinSettingStateCopyWithImpl<PinSettingState>(this as PinSettingState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PinSettingState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PinSettingState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.hasPin, _this.hasPin) || other.hasPin == _this.hasPin)&&(identical(other.pin, _this.pin) || other.pin == _this.pin)&&(identical(other.confirmation, _this.confirmation) || other.confirmation == _this.confirmation)&&const DeepCollectionEquality().equals(other.keyboard, _this.keyboard)&&(identical(other.obscure, _this.obscure) || other.obscure == _this.obscure)&&(identical(other.failedAttempts, _this.failedAttempts) || other.failedAttempts == _this.failedAttempts)&&(identical(other.timeoutSeconds, _this.timeoutSeconds) || other.timeoutSeconds == _this.timeoutSeconds)&&(identical(other.showError, _this.showError) || other.showError == _this.showError)&&(identical(other.showMismatch, _this.showMismatch) || other.showMismatch == _this.showMismatch)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as PinSettingState;
  return Object.hash(runtimeType,_this.status,_this.hasPin,_this.pin,_this.confirmation,const DeepCollectionEquality().hash(_this.keyboard),_this.obscure,_this.failedAttempts,_this.timeoutSeconds,_this.showError,_this.showMismatch,_this.error);
}

@override
String toString() {
  final _this = this as PinSettingState;
  return 'PinSettingState(status: ${_this.status}, hasPin: ${_this.hasPin}, pin: ${_this.pin}, confirmation: ${_this.confirmation}, keyboard: ${_this.keyboard}, obscure: ${_this.obscure}, failedAttempts: ${_this.failedAttempts}, timeoutSeconds: ${_this.timeoutSeconds}, showError: ${_this.showError}, showMismatch: ${_this.showMismatch}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $PinSettingStateCopyWith<$Res>  {
  factory $PinSettingStateCopyWith(PinSettingState value, $Res Function(PinSettingState) _then) = _$PinSettingStateCopyWithImpl;
@useResult
$Res call({
 PinSettingStatus status, bool hasPin, String pin, String confirmation, List<int> keyboard, bool obscure, int failedAttempts, int timeoutSeconds, bool showError, bool showMismatch, String error
});




}
/// @nodoc
class _$PinSettingStateCopyWithImpl<$Res>
    implements $PinSettingStateCopyWith<$Res> {
  _$PinSettingStateCopyWithImpl(this._self, this._then);

  final PinSettingState _self;
  final $Res Function(PinSettingState) _then;

/// Create a copy of PinSettingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? hasPin = null,Object? pin = null,Object? confirmation = null,Object? keyboard = null,Object? obscure = null,Object? failedAttempts = null,Object? timeoutSeconds = null,Object? showError = null,Object? showMismatch = null,Object? error = null,}) {
  return _then(PinSettingState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PinSettingStatus,hasPin: null == hasPin ? _self.hasPin : hasPin // ignore: cast_nullable_to_non_nullable
as bool,pin: null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,confirmation: null == confirmation ? _self.confirmation : confirmation // ignore: cast_nullable_to_non_nullable
as String,keyboard: null == keyboard ? _self.keyboard : keyboard // ignore: cast_nullable_to_non_nullable
as List<int>,obscure: null == obscure ? _self.obscure : obscure // ignore: cast_nullable_to_non_nullable
as bool,failedAttempts: null == failedAttempts ? _self.failedAttempts : failedAttempts // ignore: cast_nullable_to_non_nullable
as int,timeoutSeconds: null == timeoutSeconds ? _self.timeoutSeconds : timeoutSeconds // ignore: cast_nullable_to_non_nullable
as int,showError: null == showError ? _self.showError : showError // ignore: cast_nullable_to_non_nullable
as bool,showMismatch: null == showMismatch ? _self.showMismatch : showMismatch // ignore: cast_nullable_to_non_nullable
as bool,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PinSettingState].
extension PinSettingStatePatterns on PinSettingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PinSettingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PinSettingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PinSettingState value)  $default,){
final _that = this;
switch (_that) {
case _PinSettingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PinSettingState value)?  $default,){
final _that = this;
switch (_that) {
case _PinSettingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PinSettingStatus status,  bool hasPin,  String pin,  String confirmation,  List<int> keyboard,  bool obscure,  int failedAttempts,  int timeoutSeconds,  bool showError,  bool showMismatch,  String error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PinSettingState() when $default != null:
return $default(_that.status,_that.hasPin,_that.pin,_that.confirmation,_that.keyboard,_that.obscure,_that.failedAttempts,_that.timeoutSeconds,_that.showError,_that.showMismatch,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PinSettingStatus status,  bool hasPin,  String pin,  String confirmation,  List<int> keyboard,  bool obscure,  int failedAttempts,  int timeoutSeconds,  bool showError,  bool showMismatch,  String error)  $default,) {final _that = this;
switch (_that) {
case _PinSettingState():
return $default(_that.status,_that.hasPin,_that.pin,_that.confirmation,_that.keyboard,_that.obscure,_that.failedAttempts,_that.timeoutSeconds,_that.showError,_that.showMismatch,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PinSettingStatus status,  bool hasPin,  String pin,  String confirmation,  List<int> keyboard,  bool obscure,  int failedAttempts,  int timeoutSeconds,  bool showError,  bool showMismatch,  String error)?  $default,) {final _that = this;
switch (_that) {
case _PinSettingState() when $default != null:
return $default(_that.status,_that.hasPin,_that.pin,_that.confirmation,_that.keyboard,_that.obscure,_that.failedAttempts,_that.timeoutSeconds,_that.showError,_that.showMismatch,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _PinSettingState extends PinSettingState {
  const _PinSettingState({this.status = PinSettingStatus.loading, this.hasPin = false, this.pin = '', this.confirmation = '',  List<int> keyboard = const [], this.obscure = true, this.failedAttempts = 0, this.timeoutSeconds = 0, this.showError = false, this.showMismatch = false, this.error = ''}): _keyboard = keyboard,super._();
  

@override@JsonKey() final  PinSettingStatus status;
@override@JsonKey() final  bool hasPin;
@override@JsonKey() final  String pin;
@override@JsonKey() final  String confirmation;
 final  List<int> _keyboard;
@override@JsonKey() List<int> get keyboard {
  if (_keyboard is EqualUnmodifiableListView) return _keyboard;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_keyboard);
}

@override@JsonKey() final  bool obscure;
@override@JsonKey() final  int failedAttempts;
@override@JsonKey() final  int timeoutSeconds;
@override@JsonKey() final  bool showError;
@override@JsonKey() final  bool showMismatch;
@override@JsonKey() final  String error;

/// Create a copy of PinSettingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PinSettingStateCopyWith<_PinSettingState> get copyWith => __$PinSettingStateCopyWithImpl<_PinSettingState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PinSettingState&&(identical(other.status, status) || other.status == status)&&(identical(other.hasPin, hasPin) || other.hasPin == hasPin)&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.confirmation, confirmation) || other.confirmation == confirmation)&&const DeepCollectionEquality().equals(other.keyboard, _keyboard)&&(identical(other.obscure, obscure) || other.obscure == obscure)&&(identical(other.failedAttempts, failedAttempts) || other.failedAttempts == failedAttempts)&&(identical(other.timeoutSeconds, timeoutSeconds) || other.timeoutSeconds == timeoutSeconds)&&(identical(other.showError, showError) || other.showError == showError)&&(identical(other.showMismatch, showMismatch) || other.showMismatch == showMismatch)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,hasPin,pin,confirmation,const DeepCollectionEquality().hash(_keyboard),obscure,failedAttempts,timeoutSeconds,showError,showMismatch,error);
}

@override
String toString() {
    return 'PinSettingState(status: $status, hasPin: $hasPin, pin: $pin, confirmation: $confirmation, keyboard: $keyboard, obscure: $obscure, failedAttempts: $failedAttempts, timeoutSeconds: $timeoutSeconds, showError: $showError, showMismatch: $showMismatch, error: $error)';
}


}

/// @nodoc
abstract mixin class _$PinSettingStateCopyWith<$Res> implements $PinSettingStateCopyWith<$Res> {
  factory _$PinSettingStateCopyWith(_PinSettingState value, $Res Function(_PinSettingState) _then) = __$PinSettingStateCopyWithImpl;
@override @useResult
$Res call({
 PinSettingStatus status, bool hasPin, String pin, String confirmation, List<int> keyboard, bool obscure, int failedAttempts, int timeoutSeconds, bool showError, bool showMismatch, String error
});




}
/// @nodoc
class __$PinSettingStateCopyWithImpl<$Res>
    implements _$PinSettingStateCopyWith<$Res> {
  __$PinSettingStateCopyWithImpl(this._self, this._then);

  final _PinSettingState _self;
  final $Res Function(_PinSettingState) _then;

/// Create a copy of PinSettingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? hasPin = null,Object? pin = null,Object? confirmation = null,Object? keyboard = null,Object? obscure = null,Object? failedAttempts = null,Object? timeoutSeconds = null,Object? showError = null,Object? showMismatch = null,Object? error = null,}) {
  return _then(_PinSettingState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PinSettingStatus,hasPin: null == hasPin ? _self.hasPin : hasPin // ignore: cast_nullable_to_non_nullable
as bool,pin: null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,confirmation: null == confirmation ? _self.confirmation : confirmation // ignore: cast_nullable_to_non_nullable
as String,keyboard: null == keyboard ? _self._keyboard : keyboard // ignore: cast_nullable_to_non_nullable
as List<int>,obscure: null == obscure ? _self.obscure : obscure // ignore: cast_nullable_to_non_nullable
as bool,failedAttempts: null == failedAttempts ? _self.failedAttempts : failedAttempts // ignore: cast_nullable_to_non_nullable
as int,timeoutSeconds: null == timeoutSeconds ? _self.timeoutSeconds : timeoutSeconds // ignore: cast_nullable_to_non_nullable
as int,showError: null == showError ? _self.showError : showError // ignore: cast_nullable_to_non_nullable
as bool,showMismatch: null == showMismatch ? _self.showMismatch : showMismatch // ignore: cast_nullable_to_non_nullable
as bool,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
