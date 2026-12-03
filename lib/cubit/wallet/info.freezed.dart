// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InfoState implements DiagnosticableTreeMixin {

 Wallet? get wallet; bool get loadingTransactions; String get errLoadingTransactions; bool get loadingBalance; String get errLoadingBalance; int get balance; int get uconfBalance; List<Transaction> get transactions; String get errDeleting; bool get deleted; WalletPane get pane; bool get loadingUtxos; String get errLoadingUtxos; List<Utxo> get utxos;/// The wallet's labels, keyed by [labelKey].
 Map<String, String> get labels;/// Outpoints the user marked "do not spend".
 Set<String> get frozen; int get currentHeight; String get passPhraseTest; bool get ppTestPassed; String get errorPPTest;
/// Create a copy of InfoState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InfoStateCopyWith<InfoState> get copyWith => _$InfoStateCopyWithImpl<InfoState>(this as InfoState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  final _this = this as InfoState;
  properties
    ..add(DiagnosticsProperty('type', 'InfoState'))
    ..add(DiagnosticsProperty('wallet', _this.wallet))..add(DiagnosticsProperty('loadingTransactions', _this.loadingTransactions))..add(DiagnosticsProperty('errLoadingTransactions', _this.errLoadingTransactions))..add(DiagnosticsProperty('loadingBalance', _this.loadingBalance))..add(DiagnosticsProperty('errLoadingBalance', _this.errLoadingBalance))..add(DiagnosticsProperty('balance', _this.balance))..add(DiagnosticsProperty('uconfBalance', _this.uconfBalance))..add(DiagnosticsProperty('transactions', _this.transactions))..add(DiagnosticsProperty('errDeleting', _this.errDeleting))..add(DiagnosticsProperty('deleted', _this.deleted))..add(DiagnosticsProperty('pane', _this.pane))..add(DiagnosticsProperty('loadingUtxos', _this.loadingUtxos))..add(DiagnosticsProperty('errLoadingUtxos', _this.errLoadingUtxos))..add(DiagnosticsProperty('utxos', _this.utxos))..add(DiagnosticsProperty('labels', _this.labels))..add(DiagnosticsProperty('frozen', _this.frozen))..add(DiagnosticsProperty('currentHeight', _this.currentHeight))..add(DiagnosticsProperty('passPhraseTest', _this.passPhraseTest))..add(DiagnosticsProperty('ppTestPassed', _this.ppTestPassed))..add(DiagnosticsProperty('errorPPTest', _this.errorPPTest));
}

@override
bool operator ==(Object other) {
  final _this = this as InfoState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InfoState&&(identical(other.wallet, _this.wallet) || other.wallet == _this.wallet)&&(identical(other.loadingTransactions, _this.loadingTransactions) || other.loadingTransactions == _this.loadingTransactions)&&(identical(other.errLoadingTransactions, _this.errLoadingTransactions) || other.errLoadingTransactions == _this.errLoadingTransactions)&&(identical(other.loadingBalance, _this.loadingBalance) || other.loadingBalance == _this.loadingBalance)&&(identical(other.errLoadingBalance, _this.errLoadingBalance) || other.errLoadingBalance == _this.errLoadingBalance)&&(identical(other.balance, _this.balance) || other.balance == _this.balance)&&(identical(other.uconfBalance, _this.uconfBalance) || other.uconfBalance == _this.uconfBalance)&&const DeepCollectionEquality().equals(other.transactions, _this.transactions)&&(identical(other.errDeleting, _this.errDeleting) || other.errDeleting == _this.errDeleting)&&(identical(other.deleted, _this.deleted) || other.deleted == _this.deleted)&&(identical(other.pane, _this.pane) || other.pane == _this.pane)&&(identical(other.loadingUtxos, _this.loadingUtxos) || other.loadingUtxos == _this.loadingUtxos)&&(identical(other.errLoadingUtxos, _this.errLoadingUtxos) || other.errLoadingUtxos == _this.errLoadingUtxos)&&const DeepCollectionEquality().equals(other.utxos, _this.utxos)&&const DeepCollectionEquality().equals(other.labels, _this.labels)&&const DeepCollectionEquality().equals(other.frozen, _this.frozen)&&(identical(other.currentHeight, _this.currentHeight) || other.currentHeight == _this.currentHeight)&&(identical(other.passPhraseTest, _this.passPhraseTest) || other.passPhraseTest == _this.passPhraseTest)&&(identical(other.ppTestPassed, _this.ppTestPassed) || other.ppTestPassed == _this.ppTestPassed)&&(identical(other.errorPPTest, _this.errorPPTest) || other.errorPPTest == _this.errorPPTest));
}


@override
int get hashCode {
  final _this = this as InfoState;
  return Object.hashAll([runtimeType,_this.wallet,_this.loadingTransactions,_this.errLoadingTransactions,_this.loadingBalance,_this.errLoadingBalance,_this.balance,_this.uconfBalance,const DeepCollectionEquality().hash(_this.transactions),_this.errDeleting,_this.deleted,_this.pane,_this.loadingUtxos,_this.errLoadingUtxos,const DeepCollectionEquality().hash(_this.utxos),const DeepCollectionEquality().hash(_this.labels),const DeepCollectionEquality().hash(_this.frozen),_this.currentHeight,_this.passPhraseTest,_this.ppTestPassed,_this.errorPPTest]);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  final _this = this as InfoState;
  return 'InfoState(wallet: ${_this.wallet}, loadingTransactions: ${_this.loadingTransactions}, errLoadingTransactions: ${_this.errLoadingTransactions}, loadingBalance: ${_this.loadingBalance}, errLoadingBalance: ${_this.errLoadingBalance}, balance: ${_this.balance}, uconfBalance: ${_this.uconfBalance}, transactions: ${_this.transactions}, errDeleting: ${_this.errDeleting}, deleted: ${_this.deleted}, pane: ${_this.pane}, loadingUtxos: ${_this.loadingUtxos}, errLoadingUtxos: ${_this.errLoadingUtxos}, utxos: ${_this.utxos}, labels: ${_this.labels}, frozen: ${_this.frozen}, currentHeight: ${_this.currentHeight}, passPhraseTest: ${_this.passPhraseTest}, ppTestPassed: ${_this.ppTestPassed}, errorPPTest: ${_this.errorPPTest})';
}


}

/// @nodoc
abstract mixin class $InfoStateCopyWith<$Res>  {
  factory $InfoStateCopyWith(InfoState value, $Res Function(InfoState) _then) = _$InfoStateCopyWithImpl;
@useResult
$Res call({
 Wallet? wallet, bool loadingTransactions, String errLoadingTransactions, bool loadingBalance, String errLoadingBalance, int balance, int uconfBalance, List<Transaction> transactions, String errDeleting, bool deleted, WalletPane pane, bool loadingUtxos, String errLoadingUtxos, List<Utxo> utxos, Map<String, String> labels, Set<String> frozen, int currentHeight, String passPhraseTest, bool ppTestPassed, String errorPPTest
});


$WalletCopyWith<$Res>? get wallet;

}
/// @nodoc
class _$InfoStateCopyWithImpl<$Res>
    implements $InfoStateCopyWith<$Res> {
  _$InfoStateCopyWithImpl(this._self, this._then);

  final InfoState _self;
  final $Res Function(InfoState) _then;

/// Create a copy of InfoState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wallet = freezed,Object? loadingTransactions = null,Object? errLoadingTransactions = null,Object? loadingBalance = null,Object? errLoadingBalance = null,Object? balance = null,Object? uconfBalance = null,Object? transactions = null,Object? errDeleting = null,Object? deleted = null,Object? pane = null,Object? loadingUtxos = null,Object? errLoadingUtxos = null,Object? utxos = null,Object? labels = null,Object? frozen = null,Object? currentHeight = null,Object? passPhraseTest = null,Object? ppTestPassed = null,Object? errorPPTest = null,}) {
  return _then(InfoState(
wallet: freezed == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as Wallet?,loadingTransactions: null == loadingTransactions ? _self.loadingTransactions : loadingTransactions // ignore: cast_nullable_to_non_nullable
as bool,errLoadingTransactions: null == errLoadingTransactions ? _self.errLoadingTransactions : errLoadingTransactions // ignore: cast_nullable_to_non_nullable
as String,loadingBalance: null == loadingBalance ? _self.loadingBalance : loadingBalance // ignore: cast_nullable_to_non_nullable
as bool,errLoadingBalance: null == errLoadingBalance ? _self.errLoadingBalance : errLoadingBalance // ignore: cast_nullable_to_non_nullable
as String,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as int,uconfBalance: null == uconfBalance ? _self.uconfBalance : uconfBalance // ignore: cast_nullable_to_non_nullable
as int,transactions: null == transactions ? _self.transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<Transaction>,errDeleting: null == errDeleting ? _self.errDeleting : errDeleting // ignore: cast_nullable_to_non_nullable
as String,deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,pane: null == pane ? _self.pane : pane // ignore: cast_nullable_to_non_nullable
as WalletPane,loadingUtxos: null == loadingUtxos ? _self.loadingUtxos : loadingUtxos // ignore: cast_nullable_to_non_nullable
as bool,errLoadingUtxos: null == errLoadingUtxos ? _self.errLoadingUtxos : errLoadingUtxos // ignore: cast_nullable_to_non_nullable
as String,utxos: null == utxos ? _self.utxos : utxos // ignore: cast_nullable_to_non_nullable
as List<Utxo>,labels: null == labels ? _self.labels : labels // ignore: cast_nullable_to_non_nullable
as Map<String, String>,frozen: null == frozen ? _self.frozen : frozen // ignore: cast_nullable_to_non_nullable
as Set<String>,currentHeight: null == currentHeight ? _self.currentHeight : currentHeight // ignore: cast_nullable_to_non_nullable
as int,passPhraseTest: null == passPhraseTest ? _self.passPhraseTest : passPhraseTest // ignore: cast_nullable_to_non_nullable
as String,ppTestPassed: null == ppTestPassed ? _self.ppTestPassed : ppTestPassed // ignore: cast_nullable_to_non_nullable
as bool,errorPPTest: null == errorPPTest ? _self.errorPPTest : errorPPTest // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of InfoState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WalletCopyWith<$Res>? get wallet {
    if (_self.wallet == null) {
    return null;
  }

  return $WalletCopyWith<$Res>(_self.wallet!, (value) {
    return _then(_self.copyWith(wallet: value));
  });
}
}


/// Adds pattern-matching-related methods to [InfoState].
extension InfoStatePatterns on InfoState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InfoState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InfoState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InfoState value)  $default,){
final _that = this;
switch (_that) {
case _InfoState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InfoState value)?  $default,){
final _that = this;
switch (_that) {
case _InfoState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Wallet? wallet,  bool loadingTransactions,  String errLoadingTransactions,  bool loadingBalance,  String errLoadingBalance,  int balance,  int uconfBalance,  List<Transaction> transactions,  String errDeleting,  bool deleted,  WalletPane pane,  bool loadingUtxos,  String errLoadingUtxos,  List<Utxo> utxos,  Map<String, String> labels,  Set<String> frozen,  int currentHeight,  String passPhraseTest,  bool ppTestPassed,  String errorPPTest)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InfoState() when $default != null:
return $default(_that.wallet,_that.loadingTransactions,_that.errLoadingTransactions,_that.loadingBalance,_that.errLoadingBalance,_that.balance,_that.uconfBalance,_that.transactions,_that.errDeleting,_that.deleted,_that.pane,_that.loadingUtxos,_that.errLoadingUtxos,_that.utxos,_that.labels,_that.frozen,_that.currentHeight,_that.passPhraseTest,_that.ppTestPassed,_that.errorPPTest);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Wallet? wallet,  bool loadingTransactions,  String errLoadingTransactions,  bool loadingBalance,  String errLoadingBalance,  int balance,  int uconfBalance,  List<Transaction> transactions,  String errDeleting,  bool deleted,  WalletPane pane,  bool loadingUtxos,  String errLoadingUtxos,  List<Utxo> utxos,  Map<String, String> labels,  Set<String> frozen,  int currentHeight,  String passPhraseTest,  bool ppTestPassed,  String errorPPTest)  $default,) {final _that = this;
switch (_that) {
case _InfoState():
return $default(_that.wallet,_that.loadingTransactions,_that.errLoadingTransactions,_that.loadingBalance,_that.errLoadingBalance,_that.balance,_that.uconfBalance,_that.transactions,_that.errDeleting,_that.deleted,_that.pane,_that.loadingUtxos,_that.errLoadingUtxos,_that.utxos,_that.labels,_that.frozen,_that.currentHeight,_that.passPhraseTest,_that.ppTestPassed,_that.errorPPTest);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Wallet? wallet,  bool loadingTransactions,  String errLoadingTransactions,  bool loadingBalance,  String errLoadingBalance,  int balance,  int uconfBalance,  List<Transaction> transactions,  String errDeleting,  bool deleted,  WalletPane pane,  bool loadingUtxos,  String errLoadingUtxos,  List<Utxo> utxos,  Map<String, String> labels,  Set<String> frozen,  int currentHeight,  String passPhraseTest,  bool ppTestPassed,  String errorPPTest)?  $default,) {final _that = this;
switch (_that) {
case _InfoState() when $default != null:
return $default(_that.wallet,_that.loadingTransactions,_that.errLoadingTransactions,_that.loadingBalance,_that.errLoadingBalance,_that.balance,_that.uconfBalance,_that.transactions,_that.errDeleting,_that.deleted,_that.pane,_that.loadingUtxos,_that.errLoadingUtxos,_that.utxos,_that.labels,_that.frozen,_that.currentHeight,_that.passPhraseTest,_that.ppTestPassed,_that.errorPPTest);case _:
  return null;

}
}

}

/// @nodoc


class _InfoState extends InfoState with DiagnosticableTreeMixin {
  const _InfoState({required this.wallet, this.loadingTransactions = false, this.errLoadingTransactions = '', this.loadingBalance = false, this.errLoadingBalance = '', this.balance = 0, this.uconfBalance = 0,  List<Transaction> transactions = const [], this.errDeleting = '', this.deleted = false, this.pane = WalletPane.history, this.loadingUtxos = false, this.errLoadingUtxos = '',  List<Utxo> utxos = const [],  Map<String, String> labels = const {},  Set<String> frozen = const {}, this.currentHeight = 0, this.passPhraseTest = '', this.ppTestPassed = false, this.errorPPTest = ''}): _transactions = transactions,_utxos = utxos,_labels = labels,_frozen = frozen,super._();
  

@override final  Wallet? wallet;
@override@JsonKey() final  bool loadingTransactions;
@override@JsonKey() final  String errLoadingTransactions;
@override@JsonKey() final  bool loadingBalance;
@override@JsonKey() final  String errLoadingBalance;
@override@JsonKey() final  int balance;
@override@JsonKey() final  int uconfBalance;
 final  List<Transaction> _transactions;
@override@JsonKey() List<Transaction> get transactions {
  if (_transactions is EqualUnmodifiableListView) return _transactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_transactions);
}

@override@JsonKey() final  String errDeleting;
@override@JsonKey() final  bool deleted;
@override@JsonKey() final  WalletPane pane;
@override@JsonKey() final  bool loadingUtxos;
@override@JsonKey() final  String errLoadingUtxos;
 final  List<Utxo> _utxos;
@override@JsonKey() List<Utxo> get utxos {
  if (_utxos is EqualUnmodifiableListView) return _utxos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_utxos);
}

/// The wallet's labels, keyed by [labelKey].
 final  Map<String, String> _labels;
/// The wallet's labels, keyed by [labelKey].
@override@JsonKey() Map<String, String> get labels {
  if (_labels is EqualUnmodifiableMapView) return _labels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_labels);
}

/// Outpoints the user marked "do not spend".
 final  Set<String> _frozen;
/// Outpoints the user marked "do not spend".
@override@JsonKey() Set<String> get frozen {
  if (_frozen is EqualUnmodifiableSetView) return _frozen;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_frozen);
}

@override@JsonKey() final  int currentHeight;
@override@JsonKey() final  String passPhraseTest;
@override@JsonKey() final  bool ppTestPassed;
@override@JsonKey() final  String errorPPTest;

/// Create a copy of InfoState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InfoStateCopyWith<_InfoState> get copyWith => __$InfoStateCopyWithImpl<_InfoState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties
    ..add(DiagnosticsProperty('type', 'InfoState'))
    ..add(DiagnosticsProperty('wallet', wallet))..add(DiagnosticsProperty('loadingTransactions', loadingTransactions))..add(DiagnosticsProperty('errLoadingTransactions', errLoadingTransactions))..add(DiagnosticsProperty('loadingBalance', loadingBalance))..add(DiagnosticsProperty('errLoadingBalance', errLoadingBalance))..add(DiagnosticsProperty('balance', balance))..add(DiagnosticsProperty('uconfBalance', uconfBalance))..add(DiagnosticsProperty('transactions', transactions))..add(DiagnosticsProperty('errDeleting', errDeleting))..add(DiagnosticsProperty('deleted', deleted))..add(DiagnosticsProperty('pane', pane))..add(DiagnosticsProperty('loadingUtxos', loadingUtxos))..add(DiagnosticsProperty('errLoadingUtxos', errLoadingUtxos))..add(DiagnosticsProperty('utxos', utxos))..add(DiagnosticsProperty('labels', labels))..add(DiagnosticsProperty('frozen', frozen))..add(DiagnosticsProperty('currentHeight', currentHeight))..add(DiagnosticsProperty('passPhraseTest', passPhraseTest))..add(DiagnosticsProperty('ppTestPassed', ppTestPassed))..add(DiagnosticsProperty('errorPPTest', errorPPTest));
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InfoState&&(identical(other.wallet, wallet) || other.wallet == wallet)&&(identical(other.loadingTransactions, loadingTransactions) || other.loadingTransactions == loadingTransactions)&&(identical(other.errLoadingTransactions, errLoadingTransactions) || other.errLoadingTransactions == errLoadingTransactions)&&(identical(other.loadingBalance, loadingBalance) || other.loadingBalance == loadingBalance)&&(identical(other.errLoadingBalance, errLoadingBalance) || other.errLoadingBalance == errLoadingBalance)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.uconfBalance, uconfBalance) || other.uconfBalance == uconfBalance)&&const DeepCollectionEquality().equals(other.transactions, _transactions)&&(identical(other.errDeleting, errDeleting) || other.errDeleting == errDeleting)&&(identical(other.deleted, deleted) || other.deleted == deleted)&&(identical(other.pane, pane) || other.pane == pane)&&(identical(other.loadingUtxos, loadingUtxos) || other.loadingUtxos == loadingUtxos)&&(identical(other.errLoadingUtxos, errLoadingUtxos) || other.errLoadingUtxos == errLoadingUtxos)&&const DeepCollectionEquality().equals(other.utxos, _utxos)&&const DeepCollectionEquality().equals(other.labels, _labels)&&const DeepCollectionEquality().equals(other.frozen, _frozen)&&(identical(other.currentHeight, currentHeight) || other.currentHeight == currentHeight)&&(identical(other.passPhraseTest, passPhraseTest) || other.passPhraseTest == passPhraseTest)&&(identical(other.ppTestPassed, ppTestPassed) || other.ppTestPassed == ppTestPassed)&&(identical(other.errorPPTest, errorPPTest) || other.errorPPTest == errorPPTest));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,wallet,loadingTransactions,errLoadingTransactions,loadingBalance,errLoadingBalance,balance,uconfBalance,const DeepCollectionEquality().hash(_transactions),errDeleting,deleted,pane,loadingUtxos,errLoadingUtxos,const DeepCollectionEquality().hash(_utxos),const DeepCollectionEquality().hash(_labels),const DeepCollectionEquality().hash(_frozen),currentHeight,passPhraseTest,ppTestPassed,errorPPTest]);
}

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
    return 'InfoState(wallet: $wallet, loadingTransactions: $loadingTransactions, errLoadingTransactions: $errLoadingTransactions, loadingBalance: $loadingBalance, errLoadingBalance: $errLoadingBalance, balance: $balance, uconfBalance: $uconfBalance, transactions: $transactions, errDeleting: $errDeleting, deleted: $deleted, pane: $pane, loadingUtxos: $loadingUtxos, errLoadingUtxos: $errLoadingUtxos, utxos: $utxos, labels: $labels, frozen: $frozen, currentHeight: $currentHeight, passPhraseTest: $passPhraseTest, ppTestPassed: $ppTestPassed, errorPPTest: $errorPPTest)';
}


}

/// @nodoc
abstract mixin class _$InfoStateCopyWith<$Res> implements $InfoStateCopyWith<$Res> {
  factory _$InfoStateCopyWith(_InfoState value, $Res Function(_InfoState) _then) = __$InfoStateCopyWithImpl;
@override @useResult
$Res call({
 Wallet? wallet, bool loadingTransactions, String errLoadingTransactions, bool loadingBalance, String errLoadingBalance, int balance, int uconfBalance, List<Transaction> transactions, String errDeleting, bool deleted, WalletPane pane, bool loadingUtxos, String errLoadingUtxos, List<Utxo> utxos, Map<String, String> labels, Set<String> frozen, int currentHeight, String passPhraseTest, bool ppTestPassed, String errorPPTest
});


@override $WalletCopyWith<$Res>? get wallet;

}
/// @nodoc
class __$InfoStateCopyWithImpl<$Res>
    implements _$InfoStateCopyWith<$Res> {
  __$InfoStateCopyWithImpl(this._self, this._then);

  final _InfoState _self;
  final $Res Function(_InfoState) _then;

/// Create a copy of InfoState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wallet = freezed,Object? loadingTransactions = null,Object? errLoadingTransactions = null,Object? loadingBalance = null,Object? errLoadingBalance = null,Object? balance = null,Object? uconfBalance = null,Object? transactions = null,Object? errDeleting = null,Object? deleted = null,Object? pane = null,Object? loadingUtxos = null,Object? errLoadingUtxos = null,Object? utxos = null,Object? labels = null,Object? frozen = null,Object? currentHeight = null,Object? passPhraseTest = null,Object? ppTestPassed = null,Object? errorPPTest = null,}) {
  return _then(_InfoState(
wallet: freezed == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as Wallet?,loadingTransactions: null == loadingTransactions ? _self.loadingTransactions : loadingTransactions // ignore: cast_nullable_to_non_nullable
as bool,errLoadingTransactions: null == errLoadingTransactions ? _self.errLoadingTransactions : errLoadingTransactions // ignore: cast_nullable_to_non_nullable
as String,loadingBalance: null == loadingBalance ? _self.loadingBalance : loadingBalance // ignore: cast_nullable_to_non_nullable
as bool,errLoadingBalance: null == errLoadingBalance ? _self.errLoadingBalance : errLoadingBalance // ignore: cast_nullable_to_non_nullable
as String,balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as int,uconfBalance: null == uconfBalance ? _self.uconfBalance : uconfBalance // ignore: cast_nullable_to_non_nullable
as int,transactions: null == transactions ? _self._transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<Transaction>,errDeleting: null == errDeleting ? _self.errDeleting : errDeleting // ignore: cast_nullable_to_non_nullable
as String,deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as bool,pane: null == pane ? _self.pane : pane // ignore: cast_nullable_to_non_nullable
as WalletPane,loadingUtxos: null == loadingUtxos ? _self.loadingUtxos : loadingUtxos // ignore: cast_nullable_to_non_nullable
as bool,errLoadingUtxos: null == errLoadingUtxos ? _self.errLoadingUtxos : errLoadingUtxos // ignore: cast_nullable_to_non_nullable
as String,utxos: null == utxos ? _self._utxos : utxos // ignore: cast_nullable_to_non_nullable
as List<Utxo>,labels: null == labels ? _self._labels : labels // ignore: cast_nullable_to_non_nullable
as Map<String, String>,frozen: null == frozen ? _self._frozen : frozen // ignore: cast_nullable_to_non_nullable
as Set<String>,currentHeight: null == currentHeight ? _self.currentHeight : currentHeight // ignore: cast_nullable_to_non_nullable
as int,passPhraseTest: null == passPhraseTest ? _self.passPhraseTest : passPhraseTest // ignore: cast_nullable_to_non_nullable
as String,ppTestPassed: null == ppTestPassed ? _self.ppTestPassed : ppTestPassed // ignore: cast_nullable_to_non_nullable
as bool,errorPPTest: null == errorPPTest ? _self.errorPPTest : errorPPTest // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of InfoState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WalletCopyWith<$Res>? get wallet {
    if (_self.wallet == null) {
    return null;
  }

  return $WalletCopyWith<$Res>(_self.wallet!, (value) {
    return _then(_self.copyWith(wallet: value));
  });
}
}

// dart format on
