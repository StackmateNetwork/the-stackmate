/// An unspent output (coin) the wallet controls.
///
/// Plain immutable value so it can be returned from a background isolate.
class Utxo {
  const Utxo({
    required this.txid,
    required this.vout,
    required this.value,
    required this.address,
    required this.isChange,
    required this.derivationIndex,
    required this.height,
  });

  final String txid;
  final int vout;

  /// Amount in sats.
  final int value;
  final String address;

  /// Whether the coin is on the internal (change) keychain.
  final bool isChange;
  final int derivationIndex;

  /// Confirmation height, or 0 while unconfirmed.
  final int height;

  /// `txid:vout`, the BIP-329 `ref` of an output label.
  String get outpoint => '$txid:$vout';

  bool get isConfirmed => height > 0;

  int confirmations(int currentHeight) =>
      isConfirmed && currentHeight >= height ? currentHeight - height + 1 : 0;

  /// Short form for lists: first and last characters of the txid.
  String outpointShort() =>
      '${txid.substring(0, 6)}…${txid.substring(txid.length - 4)}:$vout';

  @override
  bool operator ==(Object other) =>
      other is Utxo &&
      other.txid == txid &&
      other.vout == vout &&
      other.value == value &&
      other.address == address &&
      other.isChange == isChange &&
      other.derivationIndex == derivationIndex &&
      other.height == height;

  @override
  int get hashCode => Object.hash(
    txid,
    vout,
    value,
    address,
    isChange,
    derivationIndex,
    height,
  );
}
