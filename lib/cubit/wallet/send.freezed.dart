// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'send.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SendState implements DiagnosticableTreeMixin {

 Wallet get wallet; SendSteps get currentStep; bool get loadingStart; bool get calculatingFees; bool get buildingTx; bool get sendingTx; String get errLoading; String get errAddress; String get errSending; String get errAmount; String get errFees; String get txOutputs; String get address; String get amount; int? get feeSlow; int? get feeMedium; int? get feeFast; int? get balance; int get feesOption; String get psbt; String get txId; int? get finalFee; int? get finalAmount; bool get sweepWallet;/// The wallet's coins as of its last sync; empty until loaded.
 List<Utxo> get utxos;/// Outpoints the user marked "do not spend".
 Set<String> get frozen;/// Outpoints the user picked to spend; empty means automatic selection.
 Set<String> get selected;/// The wallet's labels, keyed by [labelKey].
 Map<String, String> get labels;
/// Create a copy of SendState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SendStateCopyWith<SendState> get copyWith => _$SendStateCopyWithImpl<SendState>(this as SendState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as SendState;
  properties
    ..add(DiagnosticsProperty('type', 'SendState'))
    ..add(DiagnosticsProperty('wallet', _this.wallet))..add(DiagnosticsProperty('currentStep', _this.currentStep))..add(DiagnosticsProperty('loadingStart', _this.loadingStart))..add(DiagnosticsProperty('calculatingFees', _this.calculatingFees))..add(DiagnosticsProperty('buildingTx', _this.buildingTx))..add(DiagnosticsProperty('sendingTx', _this.sendingTx))..add(DiagnosticsProperty('errLoading', _this.errLoading))..add(DiagnosticsProperty('errAddress', _this.errAddress))..add(DiagnosticsProperty('errSending', _this.errSending))..add(DiagnosticsProperty('errAmount', _this.errAmount))..add(DiagnosticsProperty('errFees', _this.errFees))..add(DiagnosticsProperty('txOutputs', _this.txOutputs))..add(DiagnosticsProperty('address', _this.address))..add(DiagnosticsProperty('amount', _this.amount))..add(DiagnosticsProperty('feeSlow', _this.feeSlow))..add(DiagnosticsProperty('feeMedium', _this.feeMedium))..add(DiagnosticsProperty('feeFast', _this.feeFast))..add(DiagnosticsProperty('balance', _this.balance))..add(DiagnosticsProperty('feesOption', _this.feesOption))..add(DiagnosticsProperty('psbt', _this.psbt))..add(DiagnosticsProperty('txId', _this.txId))..add(DiagnosticsProperty('finalFee', _this.finalFee))..add(DiagnosticsProperty('finalAmount', _this.finalAmount))..add(DiagnosticsProperty('sweepWallet', _this.sweepWallet))..add(DiagnosticsProperty('utxos', _this.utxos))..add(DiagnosticsProperty('frozen', _this.frozen))..add(DiagnosticsProperty('selected', _this.selected))..add(DiagnosticsProperty('labels', _this.labels));
}

@override
bool operator ==(Object other) {
  final _this = this as SendState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SendState&&(identical(other.wallet, _this.wallet) || other.wallet == _this.wallet)&&(identical(other.currentStep, _this.currentStep) || other.currentStep == _this.currentStep)&&(identical(other.loadingStart, _this.loadingStart) || other.loadingStart == _this.loadingStart)&&(identical(other.calculatingFees, _this.calculatingFees) || other.calculatingFees == _this.calculatingFees)&&(identical(other.buildingTx, _this.buildingTx) || other.buildingTx == _this.buildingTx)&&(identical(other.sendingTx, _this.sendingTx) || other.sendingTx == _this.sendingTx)&&(identical(other.errLoading, _this.errLoading) || other.errLoading == _this.errLoading)&&(identical(other.errAddress, _this.errAddress) || other.errAddress == _this.errAddress)&&(identical(other.errSending, _this.errSending) || other.errSending == _this.errSending)&&(identical(other.errAmount, _this.errAmount) || other.errAmount == _this.errAmount)&&(identical(other.errFees, _this.errFees) || other.errFees == _this.errFees)&&(identical(other.txOutputs, _this.txOutputs) || other.txOutputs == _this.txOutputs)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.feeSlow, _this.feeSlow) || other.feeSlow == _this.feeSlow)&&(identical(other.feeMedium, _this.feeMedium) || other.feeMedium == _this.feeMedium)&&(identical(other.feeFast, _this.feeFast) || other.feeFast == _this.feeFast)&&(identical(other.balance, _this.balance) || other.balance == _this.balance)&&(identical(other.feesOption, _this.feesOption) || other.feesOption == _this.feesOption)&&(identical(other.psbt, _this.psbt) || other.psbt == _this.psbt)&&(identical(other.txId, _this.txId) || other.txId == _this.txId)&&(identical(other.finalFee, _this.finalFee) || other.finalFee == _this.finalFee)&&(identical(other.finalAmount, _this.finalAmount) || other.finalAmount == _this.finalAmount)&&(identical(other.sweepWallet, _this.sweepWallet) || other.sweepWallet == _this.sweepWallet)&&const DeepCollectionEquality().equals(other.utxos, _this.utxos)&&const DeepCollectionEquality().equals(other.frozen, _this.frozen)&&const DeepCollectionEquality().equals(other.selected, _this.selected)&&const DeepCollectionEquality().equals(other.labels, _this.labels));
}


@override
int get hashCode {
  final _this = this as SendState;
  return Object.hashAll([runtimeType,_this.wallet,_this.currentStep,_this.loadingStart,_this.calculatingFees,_this.buildingTx,_this.sendingTx,_this.errLoading,_this.errAddress,_this.errSending,_this.errAmount,_this.errFees,_this.txOutputs,_this.address,_this.amount,_this.feeSlow,_this.feeMedium,_this.feeFast,_this.balance,_this.feesOption,_this.psbt,_this.txId,_this.finalFee,_this.finalAmount,_this.sweepWallet,const DeepCollectionEquality().hash(_this.utxos),const DeepCollectionEquality().hash(_this.frozen),const DeepCollectionEquality().hash(_this.selected),const DeepCollectionEquality().hash(_this.labels)]);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as SendState;
  return 'SendState(wallet: ${_this.wallet}, currentStep: ${_this.currentStep}, loadingStart: ${_this.loadingStart}, calculatingFees: ${_this.calculatingFees}, buildingTx: ${_this.buildingTx}, sendingTx: ${_this.sendingTx}, errLoading: ${_this.errLoading}, errAddress: ${_this.errAddress}, errSending: ${_this.errSending}, errAmount: ${_this.errAmount}, errFees: ${_this.errFees}, txOutputs: ${_this.txOutputs}, address: ${_this.address}, amount: ${_this.amount}, feeSlow: ${_this.feeSlow}, feeMedium: ${_this.feeMedium}, feeFast: ${_this.feeFast}, balance: ${_this.balance}, feesOption: ${_this.feesOption}, psbt: ${_this.psbt}, txId: ${_this.txId}, finalFee: ${_this.finalFee}, finalAmount: ${_this.finalAmount}, sweepWallet: ${_this.sweepWallet}, utxos: ${_this.utxos}, frozen: ${_this.frozen}, selected: ${_this.selected}, labels: ${_this.labels})';
}


}

/// @nodoc
abstract mixin class $SendStateCopyWith<$Res>  {
  factory $SendStateCopyWith(SendState value, $Res Function(SendState) _then) = _$SendStateCopyWithImpl;
@useResult
$Res call({
 Wallet wallet, SendSteps currentStep, bool loadingStart, bool calculatingFees, bool buildingTx, bool sendingTx, String errLoading, String errAddress, String errSending, String errAmount, String errFees, String txOutputs, String address, String amount, int? feeSlow, int? feeMedium, int? feeFast, int? balance, int feesOption, String psbt, String txId, int? finalFee, int? finalAmount, bool sweepWallet, List<Utxo> utxos, Set<String> frozen, Set<String> selected, Map<String, String> labels
});


$WalletCopyWith<$Res> get wallet;

}
/// @nodoc
class _$SendStateCopyWithImpl<$Res>
    implements $SendStateCopyWith<$Res> {
  _$SendStateCopyWithImpl(this._self, this._then);

  final SendState _self;
  final $Res Function(SendState) _then;

/// Create a copy of SendState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wallet = null,Object? currentStep = null,Object? loadingStart = null,Object? calculatingFees = null,Object? buildingTx = null,Object? sendingTx = null,Object? errLoading = null,Object? errAddress = null,Object? errSending = null,Object? errAmount = null,Object? errFees = null,Object? txOutputs = null,Object? address = null,Object? amount = null,Object? feeSlow = freezed,Object? feeMedium = freezed,Object? feeFast = freezed,Object? balance = freezed,Object? feesOption = null,Object? psbt = null,Object? txId = null,Object? finalFee = freezed,Object? finalAmount = freezed,Object? sweepWallet = null,Object? utxos = null,Object? frozen = null,Object? selected = null,Object? labels = null,}) {
  return _then(SendState(
wallet: null == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as Wallet,currentStep: null == currentStep ? _self.currentStep : currentStep // ignore: cast_nullable_to_non_nullable
as SendSteps,loadingStart: null == loadingStart ? _self.loadingStart : loadingStart // ignore: cast_nullable_to_non_nullable
as bool,calculatingFees: null == calculatingFees ? _self.calculatingFees : calculatingFees // ignore: cast_nullable_to_non_nullable
as bool,buildingTx: null == buildingTx ? _self.buildingTx : buildingTx // ignore: cast_nullable_to_non_nullable
as bool,sendingTx: null == sendingTx ? _self.sendingTx : sendingTx // ignore: cast_nullable_to_non_nullable
as bool,errLoading: null == errLoading ? _self.errLoading : errLoading // ignore: cast_nullable_to_non_nullable
as String,errAddress: null == errAddress ? _self.errAddress : errAddress // ignore: cast_nullable_to_non_nullable
as String,errSending: null == errSending ? _self.errSending : errSending // ignore: cast_nullable_to_non_nullable
as String,errAmount: null == errAmount ? _self.errAmount : errAmount // ignore: cast_nullable_to_non_nullable
as String,errFees: null == errFees ? _self.errFees : errFees // ignore: cast_nullable_to_non_nullable
as String,txOutputs: null == txOutputs ? _self.txOutputs : txOutputs // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,feeSlow: freezed == feeSlow ? _self.feeSlow : feeSlow // ignore: cast_nullable_to_non_nullable
as int?,feeMedium: freezed == feeMedium ? _self.feeMedium : feeMedium // ignore: cast_nullable_to_non_nullable
as int?,feeFast: freezed == feeFast ? _self.feeFast : feeFast // ignore: cast_nullable_to_non_nullable
as int?,balance: freezed == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as int?,feesOption: null == feesOption ? _self.feesOption : feesOption // ignore: cast_nullable_to_non_nullable
as int,psbt: null == psbt ? _self.psbt : psbt // ignore: cast_nullable_to_non_nullable
as String,txId: null == txId ? _self.txId : txId // ignore: cast_nullable_to_non_nullable
as String,finalFee: freezed == finalFee ? _self.finalFee : finalFee // ignore: cast_nullable_to_non_nullable
as int?,finalAmount: freezed == finalAmount ? _self.finalAmount : finalAmount // ignore: cast_nullable_to_non_nullable
as int?,sweepWallet: null == sweepWallet ? _self.sweepWallet : sweepWallet // ignore: cast_nullable_to_non_nullable
as bool,utxos: null == utxos ? _self.utxos : utxos // ignore: cast_nullable_to_non_nullable
as List<Utxo>,frozen: null == frozen ? _self.frozen : frozen // ignore: cast_nullable_to_non_nullable
as Set<String>,selected: null == selected ? _self.selected : selected // ignore: cast_nullable_to_non_nullable
as Set<String>,labels: null == labels ? _self.labels : labels // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}
/// Create a copy of SendState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WalletCopyWith<$Res> get wallet {
  
  return $WalletCopyWith<$Res>(_self.wallet, (value) {
    return _then(_self.copyWith(wallet: value));
  });
}
}


/// Adds pattern-matching-related methods to [SendState].
extension SendStatePatterns on SendState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SendState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SendState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SendState value)  $default,){
final _that = this;
switch (_that) {
case _SendState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SendState value)?  $default,){
final _that = this;
switch (_that) {
case _SendState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Wallet wallet,  SendSteps currentStep,  bool loadingStart,  bool calculatingFees,  bool buildingTx,  bool sendingTx,  String errLoading,  String errAddress,  String errSending,  String errAmount,  String errFees,  String txOutputs,  String address,  String amount,  int? feeSlow,  int? feeMedium,  int? feeFast,  int? balance,  int feesOption,  String psbt,  String txId,  int? finalFee,  int? finalAmount,  bool sweepWallet,  List<Utxo> utxos,  Set<String> frozen,  Set<String> selected,  Map<String, String> labels)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SendState() when $default != null:
return $default(_that.wallet,_that.currentStep,_that.loadingStart,_that.calculatingFees,_that.buildingTx,_that.sendingTx,_that.errLoading,_that.errAddress,_that.errSending,_that.errAmount,_that.errFees,_that.txOutputs,_that.address,_that.amount,_that.feeSlow,_that.feeMedium,_that.feeFast,_that.balance,_that.feesOption,_that.psbt,_that.txId,_that.finalFee,_that.finalAmount,_that.sweepWallet,_that.utxos,_that.frozen,_that.selected,_that.labels);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Wallet wallet,  SendSteps currentStep,  bool loadingStart,  bool calculatingFees,  bool buildingTx,  bool sendingTx,  String errLoading,  String errAddress,  String errSending,  String errAmount,  String errFees,  String txOutputs,  String address,  String amount,  int? feeSlow,  int? feeMedium,  int? feeFast,  int? balance,  int feesOption,  String psbt,  String txId,  int? finalFee,  int? finalAmount,  bool sweepWallet,  List<Utxo> utxos,  Set<String> frozen,  Set<String> selected,  Map<String, String> labels)  $default,) {final _that = this;
switch (_that) {
case _SendState():
return $default(_that.wallet,_that.currentStep,_that.loadingStart,_that.calculatingFees,_that.buildingTx,_that.sendingTx,_that.errLoading,_that.errAddress,_that.errSending,_that.errAmount,_that.errFees,_that.txOutputs,_that.address,_that.amount,_that.feeSlow,_that.feeMedium,_that.feeFast,_that.balance,_that.feesOption,_that.psbt,_that.txId,_that.finalFee,_that.finalAmount,_that.sweepWallet,_that.utxos,_that.frozen,_that.selected,_that.labels);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Wallet wallet,  SendSteps currentStep,  bool loadingStart,  bool calculatingFees,  bool buildingTx,  bool sendingTx,  String errLoading,  String errAddress,  String errSending,  String errAmount,  String errFees,  String txOutputs,  String address,  String amount,  int? feeSlow,  int? feeMedium,  int? feeFast,  int? balance,  int feesOption,  String psbt,  String txId,  int? finalFee,  int? finalAmount,  bool sweepWallet,  List<Utxo> utxos,  Set<String> frozen,  Set<String> selected,  Map<String, String> labels)?  $default,) {final _that = this;
switch (_that) {
case _SendState() when $default != null:
return $default(_that.wallet,_that.currentStep,_that.loadingStart,_that.calculatingFees,_that.buildingTx,_that.sendingTx,_that.errLoading,_that.errAddress,_that.errSending,_that.errAmount,_that.errFees,_that.txOutputs,_that.address,_that.amount,_that.feeSlow,_that.feeMedium,_that.feeFast,_that.balance,_that.feesOption,_that.psbt,_that.txId,_that.finalFee,_that.finalAmount,_that.sweepWallet,_that.utxos,_that.frozen,_that.selected,_that.labels);case _:
  return null;

}
}

}

/// @nodoc


class _SendState extends SendState with DiagnosticableTreeMixin {
  const _SendState({required this.wallet, this.currentStep = SendSteps.address, this.loadingStart = true, this.calculatingFees = false, this.buildingTx = false, this.sendingTx = false, this.errLoading = '', this.errAddress = '', this.errSending = '', this.errAmount = '', this.errFees = '', this.txOutputs = '', this.address = '', this.amount = '', this.feeSlow, this.feeMedium, this.feeFast, this.balance, this.feesOption = 1, this.psbt = '', this.txId = '', this.finalFee, this.finalAmount, this.sweepWallet = false,  List<Utxo> utxos = const [],  Set<String> frozen = const {},  Set<String> selected = const {},  Map<String, String> labels = const {}}): _utxos = utxos,_frozen = frozen,_selected = selected,_labels = labels,super._();
  

@override final  Wallet wallet;
@override@JsonKey() final  SendSteps currentStep;
@override@JsonKey() final  bool loadingStart;
@override@JsonKey() final  bool calculatingFees;
@override@JsonKey() final  bool buildingTx;
@override@JsonKey() final  bool sendingTx;
@override@JsonKey() final  String errLoading;
@override@JsonKey() final  String errAddress;
@override@JsonKey() final  String errSending;
@override@JsonKey() final  String errAmount;
@override@JsonKey() final  String errFees;
@override@JsonKey() final  String txOutputs;
@override@JsonKey() final  String address;
@override@JsonKey() final  String amount;
@override final  int? feeSlow;
@override final  int? feeMedium;
@override final  int? feeFast;
@override final  int? balance;
@override@JsonKey() final  int feesOption;
@override@JsonKey() final  String psbt;
@override@JsonKey() final  String txId;
@override final  int? finalFee;
@override final  int? finalAmount;
@override@JsonKey() final  bool sweepWallet;
/// The wallet's coins as of its last sync; empty until loaded.
 final  List<Utxo> _utxos;
/// The wallet's coins as of its last sync; empty until loaded.
@override@JsonKey() List<Utxo> get utxos {
  if (_utxos is EqualUnmodifiableListView) return _utxos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_utxos);
}

/// Outpoints the user marked "do not spend".
 final  Set<String> _frozen;
/// Outpoints the user marked "do not spend".
@override@JsonKey() Set<String> get frozen {
  if (_frozen is EqualUnmodifiableSetView) return _frozen;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_frozen);
}

/// Outpoints the user picked to spend; empty means automatic selection.
 final  Set<String> _selected;
/// Outpoints the user picked to spend; empty means automatic selection.
@override@JsonKey() Set<String> get selected {
  if (_selected is EqualUnmodifiableSetView) return _selected;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_selected);
}

/// The wallet's labels, keyed by [labelKey].
 final  Map<String, String> _labels;
/// The wallet's labels, keyed by [labelKey].
@override@JsonKey() Map<String, String> get labels {
  if (_labels is EqualUnmodifiableMapView) return _labels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_labels);
}


/// Create a copy of SendState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SendStateCopyWith<_SendState> get copyWith => __$SendStateCopyWithImpl<_SendState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'SendState'))
    ..add(DiagnosticsProperty('wallet', wallet))..add(DiagnosticsProperty('currentStep', currentStep))..add(DiagnosticsProperty('loadingStart', loadingStart))..add(DiagnosticsProperty('calculatingFees', calculatingFees))..add(DiagnosticsProperty('buildingTx', buildingTx))..add(DiagnosticsProperty('sendingTx', sendingTx))..add(DiagnosticsProperty('errLoading', errLoading))..add(DiagnosticsProperty('errAddress', errAddress))..add(DiagnosticsProperty('errSending', errSending))..add(DiagnosticsProperty('errAmount', errAmount))..add(DiagnosticsProperty('errFees', errFees))..add(DiagnosticsProperty('txOutputs', txOutputs))..add(DiagnosticsProperty('address', address))..add(DiagnosticsProperty('amount', amount))..add(DiagnosticsProperty('feeSlow', feeSlow))..add(DiagnosticsProperty('feeMedium', feeMedium))..add(DiagnosticsProperty('feeFast', feeFast))..add(DiagnosticsProperty('balance', balance))..add(DiagnosticsProperty('feesOption', feesOption))..add(DiagnosticsProperty('psbt', psbt))..add(DiagnosticsProperty('txId', txId))..add(DiagnosticsProperty('finalFee', finalFee))..add(DiagnosticsProperty('finalAmount', finalAmount))..add(DiagnosticsProperty('sweepWallet', sweepWallet))..add(DiagnosticsProperty('utxos', utxos))..add(DiagnosticsProperty('frozen', frozen))..add(DiagnosticsProperty('selected', selected))..add(DiagnosticsProperty('labels', labels));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendState&&(identical(other.wallet, wallet) || other.wallet == wallet)&&(identical(other.currentStep, currentStep) || other.currentStep == currentStep)&&(identical(other.loadingStart, loadingStart) || other.loadingStart == loadingStart)&&(identical(other.calculatingFees, calculatingFees) || other.calculatingFees == calculatingFees)&&(identical(other.buildingTx, buildingTx) || other.buildingTx == buildingTx)&&(identical(other.sendingTx, sendingTx) || other.sendingTx == sendingTx)&&(identical(other.errLoading, errLoading) || other.errLoading == errLoading)&&(identical(other.errAddress, errAddress) || other.errAddress == errAddress)&&(identical(other.errSending, errSending) || other.errSending == errSending)&&(identical(other.errAmount, errAmount) || other.errAmount == errAmount)&&(identical(other.errFees, errFees) || other.errFees == errFees)&&(identical(other.txOutputs, txOutputs) || other.txOutputs == txOutputs)&&(identical(other.address, address) || other.address == address)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.feeSlow, feeSlow) || other.feeSlow == feeSlow)&&(identical(other.feeMedium, feeMedium) || other.feeMedium == feeMedium)&&(identical(other.feeFast, feeFast) || other.feeFast == feeFast)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.feesOption, feesOption) || other.feesOption == feesOption)&&(identical(other.psbt, psbt) || other.psbt == psbt)&&(identical(other.txId, txId) || other.txId == txId)&&(identical(other.finalFee, finalFee) || other.finalFee == finalFee)&&(identical(other.finalAmount, finalAmount) || other.finalAmount == finalAmount)&&(identical(other.sweepWallet, sweepWallet) || other.sweepWallet == sweepWallet)&&const DeepCollectionEquality().equals(other.utxos, _utxos)&&const DeepCollectionEquality().equals(other.frozen, _frozen)&&const DeepCollectionEquality().equals(other.selected, _selected)&&const DeepCollectionEquality().equals(other.labels, _labels));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,wallet,currentStep,loadingStart,calculatingFees,buildingTx,sendingTx,errLoading,errAddress,errSending,errAmount,errFees,txOutputs,address,amount,feeSlow,feeMedium,feeFast,balance,feesOption,psbt,txId,finalFee,finalAmount,sweepWallet,const DeepCollectionEquality().hash(_utxos),const DeepCollectionEquality().hash(_frozen),const DeepCollectionEquality().hash(_selected),const DeepCollectionEquality().hash(_labels)]);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'SendState(wallet: $wallet, currentStep: $currentStep, loadingStart: $loadingStart, calculatingFees: $calculatingFees, buildingTx: $buildingTx, sendingTx: $sendingTx, errLoading: $errLoading, errAddress: $errAddress, errSending: $errSending, errAmount: $errAmount, errFees: $errFees, txOutputs: $txOutputs, address: $address, amount: $amount, feeSlow: $feeSlow, feeMedium: $feeMedium, feeFast: $feeFast, balance: $balance, feesOption: $feesOption, psbt: $psbt, txId: $txId, finalFee: $finalFee, finalAmount: $finalAmount, sweepWallet: $sweepWallet, utxos: $utxos, frozen: $frozen, selected: $selected, labels: $labels)';
}


}

/// @nodoc
abstract mixin class _$SendStateCopyWith<$Res> implements $SendStateCopyWith<$Res> {
  factory _$SendStateCopyWith(_SendState value, $Res Function(_SendState) _then) = __$SendStateCopyWithImpl;
@override @useResult
$Res call({
 Wallet wallet, SendSteps currentStep, bool loadingStart, bool calculatingFees, bool buildingTx, bool sendingTx, String errLoading, String errAddress, String errSending, String errAmount, String errFees, String txOutputs, String address, String amount, int? feeSlow, int? feeMedium, int? feeFast, int? balance, int feesOption, String psbt, String txId, int? finalFee, int? finalAmount, bool sweepWallet, List<Utxo> utxos, Set<String> frozen, Set<String> selected, Map<String, String> labels
});


@override $WalletCopyWith<$Res> get wallet;

}
/// @nodoc
class __$SendStateCopyWithImpl<$Res>
    implements _$SendStateCopyWith<$Res> {
  __$SendStateCopyWithImpl(this._self, this._then);

  final _SendState _self;
  final $Res Function(_SendState) _then;

/// Create a copy of SendState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wallet = null,Object? currentStep = null,Object? loadingStart = null,Object? calculatingFees = null,Object? buildingTx = null,Object? sendingTx = null,Object? errLoading = null,Object? errAddress = null,Object? errSending = null,Object? errAmount = null,Object? errFees = null,Object? txOutputs = null,Object? address = null,Object? amount = null,Object? feeSlow = freezed,Object? feeMedium = freezed,Object? feeFast = freezed,Object? balance = freezed,Object? feesOption = null,Object? psbt = null,Object? txId = null,Object? finalFee = freezed,Object? finalAmount = freezed,Object? sweepWallet = null,Object? utxos = null,Object? frozen = null,Object? selected = null,Object? labels = null,}) {
  return _then(_SendState(
wallet: null == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as Wallet,currentStep: null == currentStep ? _self.currentStep : currentStep // ignore: cast_nullable_to_non_nullable
as SendSteps,loadingStart: null == loadingStart ? _self.loadingStart : loadingStart // ignore: cast_nullable_to_non_nullable
as bool,calculatingFees: null == calculatingFees ? _self.calculatingFees : calculatingFees // ignore: cast_nullable_to_non_nullable
as bool,buildingTx: null == buildingTx ? _self.buildingTx : buildingTx // ignore: cast_nullable_to_non_nullable
as bool,sendingTx: null == sendingTx ? _self.sendingTx : sendingTx // ignore: cast_nullable_to_non_nullable
as bool,errLoading: null == errLoading ? _self.errLoading : errLoading // ignore: cast_nullable_to_non_nullable
as String,errAddress: null == errAddress ? _self.errAddress : errAddress // ignore: cast_nullable_to_non_nullable
as String,errSending: null == errSending ? _self.errSending : errSending // ignore: cast_nullable_to_non_nullable
as String,errAmount: null == errAmount ? _self.errAmount : errAmount // ignore: cast_nullable_to_non_nullable
as String,errFees: null == errFees ? _self.errFees : errFees // ignore: cast_nullable_to_non_nullable
as String,txOutputs: null == txOutputs ? _self.txOutputs : txOutputs // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,feeSlow: freezed == feeSlow ? _self.feeSlow : feeSlow // ignore: cast_nullable_to_non_nullable
as int?,feeMedium: freezed == feeMedium ? _self.feeMedium : feeMedium // ignore: cast_nullable_to_non_nullable
as int?,feeFast: freezed == feeFast ? _self.feeFast : feeFast // ignore: cast_nullable_to_non_nullable
as int?,balance: freezed == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as int?,feesOption: null == feesOption ? _self.feesOption : feesOption // ignore: cast_nullable_to_non_nullable
as int,psbt: null == psbt ? _self.psbt : psbt // ignore: cast_nullable_to_non_nullable
as String,txId: null == txId ? _self.txId : txId // ignore: cast_nullable_to_non_nullable
as String,finalFee: freezed == finalFee ? _self.finalFee : finalFee // ignore: cast_nullable_to_non_nullable
as int?,finalAmount: freezed == finalAmount ? _self.finalAmount : finalAmount // ignore: cast_nullable_to_non_nullable
as int?,sweepWallet: null == sweepWallet ? _self.sweepWallet : sweepWallet // ignore: cast_nullable_to_non_nullable
as bool,utxos: null == utxos ? _self._utxos : utxos // ignore: cast_nullable_to_non_nullable
as List<Utxo>,frozen: null == frozen ? _self._frozen : frozen // ignore: cast_nullable_to_non_nullable
as Set<String>,selected: null == selected ? _self._selected : selected // ignore: cast_nullable_to_non_nullable
as Set<String>,labels: null == labels ? _self._labels : labels // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

/// Create a copy of SendState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WalletCopyWith<$Res> get wallet {
  
  return $WalletCopyWith<$Res>(_self.wallet, (value) {
    return _then(_self.copyWith(wallet: value));
  });
}
}

// dart format on
