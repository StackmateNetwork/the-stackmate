import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sats/api/bitcoin_worker.dart';
import 'package:sats/cubit/chain-select.dart';
import 'package:sats/cubit/logger.dart';
import 'package:sats/cubit/node.dart';
import 'package:sats/cubit/wallets.dart';
import 'package:sats/model/blockchain.dart';
import 'package:sats/model/label.dart';
import 'package:sats/model/transaction.dart';
import 'package:sats/model/utxo.dart';
import 'package:sats/model/wallet.dart';
import 'package:sats/pkg/_locator.dart';
import 'package:sats/pkg/interface/clipboard.dart';
import 'package:sats/pkg/interface/labels.dart';
import 'package:sats/pkg/interface/launcher.dart';
import 'package:sats/pkg/interface/share.dart';
import 'package:sats/pkg/interface/storage.dart';
import 'package:sats/pkg/interface/vibrate.dart';
import 'package:sats/pkg/storage.dart';
import 'package:sats/pkg/validation.dart';
import 'package:sats/pkg/wallet_db.dart';

part 'info.freezed.dart';

/// What the wallet screen shows below its action buttons.
enum WalletPane { history, coins, info }

@freezed
abstract class InfoState with _$InfoState {
  const factory InfoState({
    required Wallet? wallet,
    @Default(false) bool loadingTransactions,
    @Default('') String errLoadingTransactions,
    @Default(false) bool loadingBalance,
    @Default('') String errLoadingBalance,
    @Default(0) int balance,
    @Default(0) int uconfBalance,
    @Default([]) List<Transaction> transactions,
    @Default('') String errDeleting,
    @Default(false) bool deleted,
    @Default(WalletPane.history) WalletPane pane,
    @Default(false) bool loadingUtxos,
    @Default('') String errLoadingUtxos,
    @Default([]) List<Utxo> utxos,

    /// The wallet's labels, keyed by [labelKey].
    @Default({}) Map<String, String> labels,

    /// Outpoints the user marked "do not spend".
    @Default({}) Set<String> frozen,
    @Default(0) int currentHeight,
    @Default('') String passPhraseTest,
    @Default(false) bool ppTestPassed,
    @Default('') String errorPPTest,
  }) = _InfoState;
  const InfoState._();

  bool zeroBalance() => balance == 0;
  bool zeroBalanceAmt() => balance == 0;

  String? labelFor(LabelType type, String ref) => labels[labelKey(type, ref)];

  /// A coin's own label, else the label of the address it was received on,
  /// else the label of the transaction that created it.
  String? coinLabel(Utxo utxo) => coinLabelIn(
    labels,
    outpoint: utxo.outpoint,
    address: utxo.address,
    txid: utxo.txid,
  );

  bool isFrozen(Utxo utxo) => frozen.contains(utxo.outpoint);
}

class InfoCubit extends Cubit<InfoState> {
  InfoCubit(
    this._walletsCubit,
    this._storage,
    this._labels,
    this._logger,
    this._launcher,
    this._share,
    this._vibrate,
    this._nodeAddressCubit,
    this._blockchainCubit,
    Wallet wallet,
  ) : super(InfoState(wallet: wallet)) {
    _init();
  }

  final WalletsCubit _walletsCubit;
  final IStorage _storage;
  final ILabelStore _labels;
  final Logger _logger;
  final IShare _share;
  final ILauncher _launcher;
  final IVibrate _vibrate;
  final ChainSelectCubit _blockchainCubit;
  final NodeAddressCubit _nodeAddressCubit;

  static const defaultTestnetExplorer =
      'https://mempool.bullbitcoin.com/testnet/tx/';
  static const defaultMainnetExplorer = 'https://mempool.bullbitcoin.com/tx/';

  static const emailShareSubject = 'Transaction Details';
  static const walletHasFunds = 'Wallet has funds';

  Future<void> _init() async {
    try {
      final wallet = state.wallet;
      walletSelected(wallet!);
      emit(
        state.copyWith(
          wallet: wallet,
          errLoadingTransactions: '',
          balance: wallet.balance,
          transactions: wallet.transactions,
          errorPPTest: '',
          ppTestPassed: false,
          pane: wallet.transactions.isEmpty
              ? WalletPane.info
              : WalletPane.history,
          labels: _labels.forWallet(wallet.uid),
          frozen: _labels.frozen(wallet.uid),
        ),
      );
      return;
    } catch (e, s) {
      emit(
        state.copyWith(
          loadingBalance: false,
          loadingTransactions: false,
          errLoadingTransactions: e.toString(),
        ),
      );
      _logger.logException(e, 'HistoryCubit.getHistory', s);
    }
  }

  Future<void> walletSelected(Wallet wallet) async {
    emit(state.copyWith(wallet: wallet));
  }

  /// Picks up changes other screens (send, receive) saved for this wallet.
  void reload() {
    final uid = state.wallet?.uid;
    final latest =
        _walletsCubit.state.wallets.where((w) => w.uid == uid).firstOrNull;
    if (latest == null) return;
    emit(
      state.copyWith(
        wallet: latest,
        balance: latest.balance,
        transactions: latest.transactions,
        labels: _labels.forWallet(latest.uid),
        frozen: _labels.frozen(latest.uid),
      ),
    );
    if (state.pane == WalletPane.coins) loadUtxos();
  }

  Future<void> sqliteSyncHistory() async {
    try {
      final wallet = state.wallet;
      emit(
        state.copyWith(
          loadingBalance: true,
          loadingTransactions: true,
          errLoadingTransactions: '',
          balance: wallet!.balance,
          transactions: wallet.transactions,
          errorPPTest: '',
          ppTestPassed: false,
        ),
      );

      final node = _nodeAddressCubit.state.getAddress();

      final dbPath = await walletDbPath(wallet.label, wallet.uid);

      final currentHeight = (await BitcoinWorker.height(
        network: _blockchainCubit.state.blockchain.name,
        nodeAddress: node,
      )).orThrow();

      emit(
        state.copyWith(
          loadingBalance: true,
          loadingTransactions: true,
          balance: wallet.balance,
          transactions: wallet.transactions,
          currentHeight: currentHeight,
        ),
      );

      final syncStat = await BitcoinWorker.sync(
        dbPath: dbPath,
        descriptor: state.wallet!.descriptor,
        nodeAddress: node,
      );
      syncStat.orThrow();
      final balance = (await BitcoinWorker.balance(
        descriptor: state.wallet!.descriptor,
        dbPath: dbPath,
      )).orThrow();

      _vibrate.vibe();

      emit(
        state.copyWith(
          loadingTransactions: true,
          loadingBalance: false,
          errLoadingTransactions: '',
          balance: balance,
          currentHeight: currentHeight,
        ),
      );
      await addBalanceToStorage(balance);

      final transactions = (await BitcoinWorker.history(
        descriptor: state.wallet!.descriptor,
        dbPath: dbPath,
      )).orThrow();

      _vibrate.vibe();

      emit(
        state.copyWith(
          loadingTransactions: false,
          loadingBalance: false,
          transactions: transactions,
          errLoadingTransactions: '',
          balance: balance,
          currentHeight: currentHeight,
        ),
      );

      await addTransactionsToStorage(transactions);

      await loadUtxos();
      return;
    } catch (e, s) {
      emit(
        state.copyWith(
          loadingBalance: false,
          loadingTransactions: false,
          errLoadingTransactions: e.toString(),
        ),
      );
      _logger.logException(e, 'HistoryCubit.getHistory', s);
    }
  }

  Future<void> updateBalance() async {
    try {
      final wallet = state.wallet;
      final node = _nodeAddressCubit.state.getAddress();

      emit(
        state.copyWith(
          loadingBalance: true,
          errLoadingTransactions: '',
          balance: wallet!.balance,
          transactions: wallet.transactions,
        ),
      );

      final dbPath = await walletDbPath(wallet.label, wallet.uid);

      final currentHeight = (await BitcoinWorker.height(
        network: _blockchainCubit.state.blockchain.name,
        nodeAddress: node,
      )).orThrow();

      emit(
        state.copyWith(
          loadingBalance: true,
          loadingTransactions: true,
          balance: wallet.balance,
          transactions: wallet.transactions,
          currentHeight: currentHeight,
        ),
      );

      final syncStat = await BitcoinWorker.sync(
        dbPath: dbPath,
        descriptor: state.wallet!.descriptor,
        nodeAddress: node,
      );

      syncStat.orThrow();

      final balance = (await BitcoinWorker.balance(
        descriptor: state.wallet!.descriptor,
        dbPath: dbPath,
      )).orThrow();

      _vibrate.vibe();

      emit(
        state.copyWith(
          loadingTransactions: false,
          loadingBalance: false,
          errLoadingTransactions: '',
          balance: balance,
          currentHeight: currentHeight,
        ),
      );
      await addBalanceToStorage(balance);
    } catch (e, s) {
      emit(
        state.copyWith(
          loadingBalance: false,
          loadingTransactions: false,
          errLoadingTransactions: e.toString(),
        ),
      );
      _logger.logException(e, 'HistoryCubit.getHistory', s);
    }
  }

  Future<void> addTransactionsToStorage(List<Transaction> transactions) async {
    final wallet = state.wallet!.copyWith(transactions: transactions);
    emit(state.copyWith(wallet: wallet));
    await _storage.saveItemAt<Wallet>(
      StoreKeys.Wallet.name,
      wallet.id!,
      wallet,
    );
    _walletsCubit.update(wallet);
  }

  Future<void> addBalanceToStorage(int balance) async {
    final wallet = state.wallet!.copyWith(balance: balance);
    emit(state.copyWith(wallet: wallet));
    await _storage.saveItemAt<Wallet>(
      StoreKeys.Wallet.name,
      wallet.id!,
      wallet,
    );
    _walletsCubit.update(wallet);
  }

  void openLink(Transaction transaction) {
    try {
      String url = '';
      if (_blockchainCubit.state.blockchain == Blockchain.test) {
        url = defaultTestnetExplorer;
      } else {
        url = defaultMainnetExplorer;
      }

      url += transaction.txid;

      _launcher.launchApp(url);
    } catch (e, s) {
      _logger.logException(e, 'HistoryCubit.openLink', s);
    }
  }

  void shareTransaction(Transaction transaction) {
    try {
      String text = '';
      text += '\nTxId: ' + transaction.txid;
      text += '\nAmount: ' + transaction.amountToBtc() + ' BTC';
      text += '\nFee: ' + transaction.feesToBtc() + ' BTC';

      _share.share(text: text, subjectForEmail: emailShareSubject);
    } catch (e, s) {
      _logger.logException(e, 'HistoryCubit.shareTransaction', s);
    }
  }

  Future<void> deleteClicked() async {
    emit(state.copyWith(errDeleting: ''));
    try {
      final wallet = state.wallet!;
      await deleteWalletDb(wallet.label, wallet.uid);
      final deleted =
          _storage.deleteItemAt<Wallet>(StoreKeys.Wallet.name, wallet.id!);
      if (deleted.hasError) throw deleted.error!;
      await _labels.deleteWallet(wallet.uid);
      _walletsCubit.refresh();
      emit(state.copyWith(deleted: true));
    } catch (e, s) {
      emit(state.copyWith(errDeleting: e.toString()));
      _logger.logException(e, 'InfoCubit.deleteClicked', s);
    }
  }

  /// Shows [pane]; selecting the pane already shown goes back to history.
  void showPane(WalletPane pane) {
    final next = state.pane == pane ? WalletPane.history : pane;
    emit(state.copyWith(pane: next));
    if (next == WalletPane.coins) loadUtxos();
  }

  /// Reads the coins from the wallet database as of the last sync.
  Future<void> loadUtxos() async {
    final wallet = state.wallet;
    if (wallet == null || state.loadingUtxos) return;
    emit(state.copyWith(loadingUtxos: true, errLoadingUtxos: ''));
    try {
      final dbPath = await walletDbPath(wallet.label, wallet.uid);
      final utxos = (await BitcoinWorker.listUnspent(
        descriptor: wallet.descriptor,
        dbPath: dbPath,
      )).orThrow();
      emit(state.copyWith(loadingUtxos: false, utxos: utxos));
    } catch (e, s) {
      emit(state.copyWith(loadingUtxos: false, errLoadingUtxos: e.toString()));
      _logger.logException(e, 'InfoCubit.loadUtxos', s);
    }
  }

  Future<void> setLabel(LabelType type, String ref, String label) async {
    final wallet = state.wallet;
    if (wallet == null) return;
    try {
      await _labels.set(wallet.uid, type, ref, label);
      emit(state.copyWith(labels: _labels.forWallet(wallet.uid)));
    } catch (e, s) {
      _logger.logException(e, 'InfoCubit.setLabel', s);
    }
  }

  /// Marks [utxo] "do not spend", or clears the mark.
  Future<void> setFrozen(Utxo utxo, bool frozen) async {
    final wallet = state.wallet;
    if (wallet == null) return;
    try {
      await _labels.setFrozen(wallet.uid, utxo.outpoint, frozen);
      emit(state.copyWith(frozen: _labels.frozen(wallet.uid)));
    } catch (e, s) {
      _logger.logException(e, 'InfoCubit.setFrozen', s);
    }
  }

  /// Imports BIP-329 labels from the clipboard. Returns a message for the
  /// user.
  Future<String> importLabels() async {
    final wallet = state.wallet;
    if (wallet == null) return 'No wallet.';
    try {
      final pasted = await locator<IClipBoard>().pasteFromClipBoard();
      final text = pasted.result?.trim() ?? '';
      if (pasted.hasError || text.isEmpty) return 'Clipboard is empty.';
      final count = await _labels.importBip329(wallet.uid, text);
      emit(
        state.copyWith(
          labels: _labels.forWallet(wallet.uid),
          frozen: _labels.frozen(wallet.uid),
        ),
      );
      return count == 0
          ? 'No BIP-329 labels found in the clipboard.'
          : 'Imported $count label${count == 1 ? '' : 's'}.';
    } catch (e, s) {
      _logger.logException(e, 'InfoCubit.importLabels', s);
      return 'Could not import labels: $e';
    }
  }

  /// Shares the wallet's labels as a BIP-329 file body.
  void exportLabels() {
    final wallet = state.wallet;
    if (wallet == null) return;
    try {
      _share.share(
        text: _labels.exportBip329(wallet.uid),
        subjectForEmail: '${wallet.label} labels (BIP-329)',
      );
    } catch (e, s) {
      _logger.logException(e, 'InfoCubit.exportLabels', s);
    }
  }

  void passPhraseChanged(String text) {
    emit(state.copyWith(passPhraseTest: text));
  }

  Future<void> testPassPhrase(String mnemonic) async {
    final seed = await BitcoinWorker.importMaster(
      mnemonic: mnemonic,
      passphrase: state.passPhraseTest,
      network: _blockchainCubit.state.blockchain.name,
    );

    final wallet = state.wallet;
    if (seed.hasError) {
      emit(
        state.copyWith(
          errorPPTest: seed.error!,
          passPhraseTest: '',
          ppTestPassed: false,
        ),
      );
    } else if (Validation.fingerPrintFromXKey(wallet!.policyElements[0]) ==
        seed.result!.fingerprint) {
      emit(
        state.copyWith(errorPPTest: '', passPhraseTest: '', ppTestPassed: true),
      );
    } else {
      emit(
        state.copyWith(
          errorPPTest: 'Fingerprint Mismatch!',
          passPhraseTest: '',
          ppTestPassed: false,
        ),
      );
    }

    await Future.delayed(const Duration(milliseconds: 500));
    emit(
      state.copyWith(ppTestPassed: false, errorPPTest: '', passPhraseTest: ''),
    );
  }
}
