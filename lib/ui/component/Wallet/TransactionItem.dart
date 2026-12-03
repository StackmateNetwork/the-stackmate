import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sats/cubit/preferences.dart';
import 'package:sats/cubit/wallet/info.dart';
import 'package:sats/model/label.dart';
import 'package:sats/model/transaction.dart';
import 'package:sats/pkg/extensions.dart';
import 'package:sats/ui/component/Wallet/BumpFee.dart';
import 'package:sats/ui/component/Wallet/LabelEditor.dart';
import 'package:sats/ui/component/common/BitcoinDisplayMedium.dart';

class TransactionItem extends StatelessWidget {
  const TransactionItem({super.key, required this.transaction});

  final Transaction transaction;

  @override
  Widget build(BuildContext c) {
    final preferences = c.select((PreferencesCubit pc) => pc.state);
    final currentHeight = c.select((InfoCubit w) => w.state.currentHeight);
    final confirmations = (currentHeight - transaction.height) + 1;
    final label = c.select(
      (InfoCubit w) => w.state.labelFor(LabelType.tx, transaction.txid),
    );
    final isReceive = transaction.isReceive();
    if (isReceive) {
      return GestureDetector(
        onTap: () {
          _showTxinfo(c, transaction);
        },
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2),
            color: c.colours.surface,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 9.0),
                    child: Text(
                      'RECEIVE'.notLocalised(),
                      style: c.fonts.titleSmall!.copyWith(
                        fontWeight: FontWeight.bold,
                        color: c.colours.onSurface,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        if (preferences.incognito) ...[
                          Text(
                            transaction.timeStr(),
                            style: c.fonts.bodySmall!.copyWith(
                              color: c.colours.onSurface,
                            ),
                          ),
                        ] else ...[
                          const Padding(padding: EdgeInsets.only(top: 8)),
                          BitcoinDisplayMedium(
                            satsAmount: transaction.received.toString(),
                            bitcoinUnit: preferences.preferredBitcoinUnit,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              _TxLabel(label: label),
              const SizedBox(height: 8),
              Text(
                'TRANSACTION ID'.notLocalised(),
                style: c.fonts.labelSmall!.copyWith(
                  color: c.colours.onSurface,
                ),
              ),
              GestureDetector(
                onTap: () {
                  //c.read<InfoCubit>().openLink(transaction);
                },
                child: Container(
                  width: c.width / 2,
                  child: Text(
                    transaction.txIdBlur(),
                    // transaction.txid,
                    style: c.fonts.bodySmall!.copyWith(
                      color: c.colours.primary,
                    ),
                  ),
                ),
              ),
              if (transaction.height == 0)
                Text(
                  'UNCONFIRMED',
                  style: c.fonts.labelSmall!.copyWith(
                    color: c.colours.error,
                  ),
                )
              else if (transaction.height != 0 &&
                  (confirmations <= 6 && confirmations >= 1))
                Text(
                  '$confirmations' + ' Confirmations',
                  style: c.fonts.labelSmall!.copyWith(
                    color: c.colours.secondary,
                  ),
                ),
            ],
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: () {
        _showTxinfo(c, transaction);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(2),
          color: c.colours.surface,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 9.0),
                  child: Text(
                    'SEND'.notLocalised(),
                    style: c.fonts.titleSmall!.copyWith(
                      fontWeight: FontWeight.bold,
                      color: c.colours.onSurface,
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (preferences.incognito) ...[
                        Text(
                          transaction.timeStr(),
                          style: c.fonts.bodySmall!.copyWith(
                            color: c.colours.onSurface,
                          ),
                        ),
                      ] else ...[
                        const Padding(padding: EdgeInsets.only(top: 8)),
                        BitcoinDisplayMedium(
                          satsAmount: transaction.sent.toString(),
                          bitcoinUnit: preferences.preferredBitcoinUnit,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            _TxLabel(label: label),
            const SizedBox(height: 8),
            Text(
              'TRANSACTION ID'.notLocalised(),
              style: c.fonts.labelSmall!.copyWith(
                color: c.colours.onSurface,
              ),
            ),
            GestureDetector(
              onTap: () {
                // c.read<InfoCubit>().openLink(transaction);
              },
              child: Container(
                width: c.width / 2,
                child: Text(
                  transaction.txIdBlur(),
                  // transaction.txid,
                  style: c.fonts.bodySmall!.copyWith(
                    color: c.colours.primary,
                  ),
                ),
              ),
            ),
            if (transaction.height == 0)
              Text(
                'UNCONFIRMED',
                style: c.fonts.labelSmall!.copyWith(
                  color: c.colours.error,
                ),
              )
            else if (transaction.height != 0 &&
                (confirmations <= 6 && confirmations >= 1))
              Text(
                '$confirmations' + ' Confirmations',
                style: c.fonts.labelSmall!.copyWith(
                  color: c.colours.secondary,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

void _showTxinfo(BuildContext c, Transaction transaction) {
  const sats = 'sats';
  final wallet = c.read<InfoCubit>().state.wallet;
  final canBump = wallet?.canSign ?? false;
  final label = c.read<InfoCubit>().state.labelFor(
    LabelType.tx,
    transaction.txid,
  );
  final isReceive = transaction.isReceive();
  if (isReceive) {
    showCupertinoModalPopup(
      context: c,
      builder: (BuildContext context) => CupertinoActionSheet(
        cancelButton: ColoredBox(
          color: c.colours.surface,
          child: CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: Text(
              'BACK',
              style:
                  c.fonts.labelLarge!.copyWith(color: c.colours.onSurface),
            ),
          ),
        ),
        title: Text(
          'Transaction Details'.toUpperCase(),
          style: c.fonts.titleLarge!.copyWith(color: c.colours.onPrimary),
        ),
        message: Container(
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2),
            color: c.colours.surface,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Text(
                    'RECEIVE'.notLocalised(),
                    style: c.fonts.titleSmall!.copyWith(
                      fontWeight: FontWeight.bold,
                      color: c.colours.onSurface,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Padding(padding: EdgeInsets.only(top: 8)),
                        BitcoinDisplayMedium(
                          satsAmount: transaction.received.toString(),
                          bitcoinUnit: sats,
                        ),
                        if (transaction.height == 0)
                          Text(
                            'UNCONFIRMED',
                            style: c.fonts.labelSmall!.copyWith(
                              color: c.colours.onSurface,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              _TxLabel(label: label),
              const SizedBox(height: 8),
              Text(
                'TRANSACTION ID'.notLocalised(),
                style: c.fonts.labelSmall!.copyWith(
                  color: c.colours.onSurface,
                ),
              ),
              GestureDetector(
                onTap: () {
                  c.read<InfoCubit>().openLink(transaction);
                },
                child: Container(
                  width: c.width / 2,
                  child: Text(
                    // transaction.txIdBlur(),
                    transaction.txid,
                    style: c.fonts.bodySmall!.copyWith(
                      color: c.colours.primary,
                    ),
                  ),
                ),
              ),
              if (transaction.timeStr() != '') ...[
                const SizedBox(height: 16),
                Text(
                  'TIME'.notLocalised(),
                  style: c.fonts.labelSmall!.copyWith(
                    color: c.colours.onSurface,
                  ),
                ),
                Text(
                  transaction.timeStr(),
                  style: c.fonts.bodySmall!.copyWith(
                    color: c.colours.onSurface,
                  ),
                ),
              ],
              const SizedBox(height: 16),
              //SizedBox(height: 8),
              Column(
                children: [
                  TextButton(
                    onPressed: () {
                      c.read<InfoCubit>().shareTransaction(transaction);
                    },
                    child: Text(
                      'SHARE'.notLocalised(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          ColoredBox(
            color: c.colours.surface,
            child: CupertinoActionSheetAction(
              onPressed: () {
                Navigator.pop(context);
                editLabel(
                  c,
                  type: LabelType.tx,
                  ref: transaction.txid,
                  title: 'TRANSACTION LABEL',
                );
              },
              child: Text(
                label == null ? 'Add label' : 'Edit label',
                style: c.fonts.labelLarge!.copyWith(color: c.colours.primary),
              ),
            ),
          ),
          if (transaction.height != 0)
            ColoredBox(
              color: c.colours.surface,
              child: CupertinoActionSheetAction(
                onPressed: () {
                  Navigator.pop(context, true);
                },
                child: Text(
                  'Success',
                  style: c.fonts.labelLarge!
                      .copyWith(color: c.colours.onSurface),
                ),
              ),
            ),
          ColoredBox(
            color: c.colours.surface,
            child: CupertinoActionSheetAction(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: Text(
                'BACK',
                style:
                    c.fonts.labelLarge!.copyWith(color: c.colours.onSurface),
              ),
            ),
          ),
        ],
      ),
    );
  } else {
    showCupertinoModalPopup(
      context: c,
      builder: (BuildContext context) => CupertinoActionSheet(
        title: Text(
          'Transaction Details'.toUpperCase(),
          style: c.fonts.titleLarge!.copyWith(color: c.colours.onPrimary),
        ),
        message: Container(
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2),
            color: c.colours.surface,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Text(
                    'SEND'.notLocalised(),
                    style: c.fonts.titleSmall!.copyWith(
                      fontWeight: FontWeight.bold,
                      color: c.colours.onSurface,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Padding(padding: EdgeInsets.only(top: 8)),
                        BitcoinDisplayMedium(
                          satsAmount: transaction.sent.toString(),
                          bitcoinUnit: sats,
                        ),
                        if (transaction.height == 0)
                          Text(
                            'UNCONFIRMED',
                            style: c.fonts.labelSmall!.copyWith(
                              color: c.colours.onSurface,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              _TxLabel(label: label),
              const SizedBox(height: 8),
              Text(
                'TRANSACTION ID'.notLocalised(),
                style: c.fonts.labelSmall!.copyWith(
                  color: c.colours.onSurface,
                ),
              ),
              GestureDetector(
                onTap: () {
                  c.read<InfoCubit>().openLink(transaction);
                },
                child: Container(
                  width: c.width / 2,
                  child: Text(
                    // transaction.txIdBlur()
                    transaction.txid,
                    style: c.fonts.bodySmall!.copyWith(
                      color: c.colours.primary,
                    ),
                  ),
                ),
              ),
              ...[
                const SizedBox(height: 16),
                if (transaction.timeStr() != '') ...[
                  const SizedBox(height: 16),
                  Text(
                    'TIME'.notLocalised(),
                    style: c.fonts.labelSmall!.copyWith(
                      color: c.colours.onSurface,
                    ),
                  ),
                  Text(
                    transaction.timeStr(),
                    style: c.fonts.bodySmall!.copyWith(
                      color: c.colours.onSurface,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                const SizedBox(height: 16),
                Text(
                  'AMOUNT'.notLocalised(),
                  style: c.fonts.labelSmall!.copyWith(
                    color: c.colours.onSurface,
                  ),
                ),
                Text(
                  NumberFormat('###,000')
                          .format(double.parse(transaction.sent.toString())) +
                      ' sats',
                  style: c.fonts.bodySmall!.copyWith(
                    color: c.colours.onSurface,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Fees'.notLocalised(),
                  style: c.fonts.labelSmall!.copyWith(
                    color: c.colours.onSurface,
                  ),
                ),
                Text(
                  NumberFormat('###,000')
                          .format(double.parse(transaction.fee.toString())) +
                      ' sats',
                  style: c.fonts.bodySmall!.copyWith(
                    color: c.colours.onSurface,
                  ),
                ),
                const SizedBox(height: 16),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        c.read<InfoCubit>().shareTransaction(transaction);
                      },
                      child: Text('SHARE'.notLocalised()),
                    ),
                    const SizedBox(width: 32),
                  ],
                ),
              ],
            ],
          ),
        ),
        actions: [
          ColoredBox(
            color: c.colours.surface,
            child: CupertinoActionSheetAction(
              onPressed: () {
                Navigator.pop(context);
                editLabel(
                  c,
                  type: LabelType.tx,
                  ref: transaction.txid,
                  title: 'TRANSACTION LABEL',
                );
              },
              child: Text(
                label == null ? 'Add label' : 'Edit label',
                style: c.fonts.labelLarge!.copyWith(color: c.colours.primary),
              ),
            ),
          ),
          if (transaction.height == 0 && canBump)
            ColoredBox(
              color: c.colours.surface,
              child: CupertinoActionSheetAction(
                child: Text(
                  'Bump fee',
                  style: c.fonts.labelLarge!.copyWith(color: c.colours.primary),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  showBumpFeeSheet(c, transaction);
                },
              ),
            )
          else if (transaction.height != 0)
            ColoredBox(
              color: c.colours.surface,
              child: CupertinoActionSheetAction(
                onPressed: () {
                  Navigator.pop(context, true);
                },
                child: Text(
                  'Success',
                  style: c.fonts.labelLarge!
                      .copyWith(color: c.colours.onSurface),
                ),
              ),
            ),
          ColoredBox(
            color: c.colours.surface,
            child: CupertinoActionSheetAction(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: Text(
                'BACK',
                style:
                    c.fonts.labelLarge!.copyWith(color: c.colours.onSurface),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TxLabel extends StatelessWidget {
  const _TxLabel({required this.label});

  final String? label;

  @override
  Widget build(BuildContext c) {
    if (label == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Text(
        label!,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: c.fonts.bodyMedium!.copyWith(
          fontWeight: FontWeight.bold,
          color: c.colours.onSurface,
        ),
      ),
    );
  }
}
