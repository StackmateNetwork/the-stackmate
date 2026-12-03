import 'package:sats/model/core.dart';
import 'package:sats/model/result.dart';
import 'package:sats/model/transaction.dart';
import 'package:sats/model/utxo.dart';

abstract class IStackMateBitcoin {
  R<Seed> generateMaster({
    required String length,
    required String passphrase,
    required String network,
  });

  /// Whether [mnemonic] is a BIP39 phrase with a valid checksum.
  bool isValidMnemonic(String mnemonic);

  R<Seed> importMaster({
    required String mnemonic,
    required String passphrase,
    required String network,
  });

  R<DerivedKeys> deriveHardened({
    required String masterXPriv,
    required String account,
    required String purpose,
  });

  R<String> compile({required String policy, required String scriptType});

  R<double> estimateNetworkFee({
    required String targetSize,
    required String network,
    required String nodeAddress,
  });

  R<int> getWeight({required String descriptor, required String psbt});

  R<NetworkFees> feeRateToAbsolute({
    required String feeRate,
    required String weight,
  });

  R<String> sqliteSync({
    required String dbPath,
    required String descriptor,
    required String nodeAddress,
  });

  R<int> sqliteBalance({required String descriptor, required String dbPath});

  R<int> getHeight({required String network, required String nodeAddress});

  R<List<Transaction>> sqliteHistory({
    required String descriptor,
    required String dbPath,
  });

  /// The wallet's unspent outputs as of its last sync, largest first.
  /// Reads the local database only; nothing touches the network.
  R<List<Utxo>> sqliteListUnspent({
    required String descriptor,
    required String dbPath,
  });

  /// Whether [address] is a valid address on [network] ('main' or 'test').
  bool isValidAddress({required String address, required String network});

  R<String> getAddress({required String descriptor, required String index});

  R<Address> lastUnusedAddress({
    required String descriptor,
    required String dbPath,
  });

  /// Builds an unsigned transaction paying [txOutputs]
  /// (`address:sats,...`; 0 sats or [sweep] 'true' sends everything).
  ///
  /// When [utxos] (outpoints, `txid:vout`) is non-empty, only those coins are
  /// spent; a sweep then spends exactly them. Otherwise coins are picked
  /// automatically, never touching [unspendable].
  R<PSBT> sqliteBuildTransaction({
    required String descriptor,
    required String dbPath,
    required String txOutputs,
    required String feeAbsolute,
    required String policyPath,
    required String sweep,
    List<String> utxos = const [],
    List<String> unspendable = const [],
  });

  R<List<DecodedTxOutput>> decodePsbt({
    required String network,
    required String psbt,
  });

  R<PSBT> signTransaction({
    required String descriptor,
    required String unsignedPSBT,
  });

  Future<R<String>> broadcastTransaction({
    required String descriptor,
    required String nodeAddress,
    required String signedPSBT,
  });

  /// Builds a replacement (RBF) for an unconfirmed wallet transaction
  /// paying [feeRate] sat/vB. The returned PSBT still needs signing.
  R<PSBT> sqliteBumpFee({
    required String descriptor,
    required String dbPath,
    required String txid,
    required String feeRate,
  });
}
