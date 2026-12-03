import 'package:sats/model/label.dart';

/// Per-wallet labels for transactions, addresses and coins.
abstract class ILabelStore {
  String? get(String walletUid, LabelType type, String ref);

  /// Every label of the wallet, keyed by [labelKey].
  Map<String, String> forWallet(String walletUid);

  /// Saves [label] (trimmed, capped at [maxLabelLength]); an empty label
  /// removes it.
  Future<void> set(String walletUid, LabelType type, String ref, String label);

  /// Outpoints (`txid:vout`) the user marked "do not spend".
  Set<String> frozen(String walletUid);

  Future<void> setFrozen(String walletUid, String outpoint, bool frozen);

  /// Removes the wallet's labels and frozen coins.
  Future<void> deleteWallet(String walletUid);

  /// The wallet's labels as BIP-329 JSON Lines. Frozen coins are output
  /// records with `"spendable": false`.
  String exportBip329(String walletUid);

  /// Adds the tx, addr and output labels from BIP-329 JSON Lines, replacing
  /// existing ones with the same ref, and freezes or unfreezes outputs that
  /// carry `spendable`. Other types and malformed lines are skipped.
  /// Returns how many records were applied.
  Future<int> importBip329(String walletUid, String jsonLines);
}
