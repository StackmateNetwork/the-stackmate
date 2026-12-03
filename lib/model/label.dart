/// What a label is attached to, using the BIP-329 `type` names.
enum LabelType {
  /// A transaction; `ref` is the txid.
  tx,

  /// An address; `ref` is the address.
  addr,

  /// An output (coin); `ref` is `txid:vout`.
  output;

  static LabelType? fromBip329(String type) =>
      values.where((t) => t.name == type).firstOrNull;
}

/// BIP-329 recommends labels of at most this many characters.
const maxLabelLength = 255;

/// Key of a label within one wallet, e.g. `output|<txid>:0`.
String labelKey(LabelType type, String ref) => '${type.name}|$ref';

/// A coin's label from a wallet's [labels] (keyed by [labelKey]): its own
/// label, else the label of the address it was received on, else the label
/// of the transaction that created it.
String? coinLabelIn(
  Map<String, String> labels, {
  required String outpoint,
  required String address,
  required String txid,
}) =>
    labels[labelKey(LabelType.output, outpoint)] ??
    labels[labelKey(LabelType.addr, address)] ??
    labels[labelKey(LabelType.tx, txid)];
