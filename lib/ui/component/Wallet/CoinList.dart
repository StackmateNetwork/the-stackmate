import 'package:animate_do/animate_do.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sats/cubit/preferences.dart';
import 'package:sats/cubit/wallet/info.dart';
import 'package:sats/model/label.dart';
import 'package:sats/model/utxo.dart';
import 'package:sats/pkg/extensions.dart';
import 'package:sats/ui/component/Wallet/LabelEditor.dart';
import 'package:sats/ui/component/common/BitcoinDisplayMedium.dart';
import 'package:sats/ui/component/common/SuccessHandler.dart';

/// The wallet's unspent coins as of the last sync.
class CoinsList extends StatelessWidget {
  const CoinsList({super.key});

  @override
  Widget build(BuildContext c) {
    final utxos = c.select((InfoCubit w) => w.state.utxos);
    final loading = c.select((InfoCubit w) => w.state.loadingUtxos);
    final error = c.select((InfoCubit w) => w.state.errLoadingUtxos);
    final hasLabels = c.select(
      (InfoCubit w) => w.state.labels.isNotEmpty || w.state.frozen.isNotEmpty,
    );

    final Widget body;
    if (error.isNotEmpty) {
      body = _message(c, 'Could not load coins: $error');
    } else if (utxos.isEmpty) {
      body = _message(c, loading ? 'Loading coins…' : 'No coins');
    } else {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [for (final u in utxos) CoinItem(utxo: u)],
      );
    }

    return FadeIn(
      delay: const Duration(milliseconds: 300),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16, top: 24, bottom: 16),
            child: Row(
              children: [
                Text(
                  utxos.isEmpty ? 'COINS' : 'COINS (${utxos.length})',
                  style: c.fonts.labelSmall!.copyWith(
                    color: c.colours.onSurface,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () async {
                    final message = await c.read<InfoCubit>().importLabels();
                    if (c.mounted) handleSuccess(c, message);
                  },
                  child: const Text('IMPORT'),
                ),
                if (hasLabels)
                  TextButton(
                    onPressed: () => c.read<InfoCubit>().exportLabels(),
                    child: const Text('EXPORT'),
                  ),
              ],
            ),
          ),
          body,
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _message(BuildContext c, String text) => Padding(
    padding: const EdgeInsets.only(left: 16, bottom: 24),
    child: Text(
      text,
      style: c.fonts.labelSmall!.copyWith(color: c.colours.onSurface),
    ),
  );
}

class CoinItem extends StatelessWidget {
  const CoinItem({super.key, required this.utxo});

  final Utxo utxo;

  @override
  Widget build(BuildContext c) {
    final preferences = c.select((PreferencesCubit pc) => pc.state);
    final currentHeight = c.select((InfoCubit w) => w.state.currentHeight);
    final label = c.select((InfoCubit w) => w.state.coinLabel(utxo));
    final frozen = c.select((InfoCubit w) => w.state.isFrozen(utxo));
    final confirmations = utxo.confirmations(currentHeight);

    return GestureDetector(
      onTap: () => _showCoinInfo(c, utxo),
      child: Opacity(
        opacity: frozen ? 0.6 : 1,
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      label ?? 'No label',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: c.fonts.titleSmall!.copyWith(
                        fontWeight: label == null ? null : FontWeight.bold,
                        color: label == null
                            ? c.colours.onSurface.withValues(alpha: 0.5)
                            : c.colours.onSurface,
                      ),
                    ),
                  ),
                  if (preferences.incognito)
                    Text(
                      '••••',
                      style: c.fonts.titleLarge!.copyWith(
                        color: c.colours.onPrimary,
                      ),
                    )
                  else
                    BitcoinDisplayMedium(
                      satsAmount: utxo.value.toString(),
                      bitcoinUnit: preferences.preferredBitcoinUnit,
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                utxo.outpointShort(),
                style: c.fonts.bodySmall!.copyWith(color: c.colours.primary),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  if (frozen) ...[
                    _Badge(text: 'FROZEN', color: c.colours.error),
                    const SizedBox(width: 8),
                  ],
                  if (utxo.isChange) ...[
                    _Badge(text: 'CHANGE', color: c.colours.tertiary),
                    const SizedBox(width: 8),
                  ],
                  if (!utxo.isConfirmed)
                    _Badge(text: 'UNCONFIRMED', color: c.colours.error)
                  else if (confirmations <= 6 && confirmations >= 1)
                    _Badge(
                      text: '$confirmations CONFIRMATIONS',
                      color: c.colours.secondary,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext c) =>
      Text(text, style: c.fonts.labelSmall!.copyWith(color: color));
}

void _showCoinInfo(BuildContext c, Utxo utxo) {
  final cubit = c.read<InfoCubit>();
  final coinLabel = cubit.state.labelFor(LabelType.output, utxo.outpoint);
  final addrLabel = cubit.state.labelFor(LabelType.addr, utxo.address);
  final txLabel = cubit.state.labelFor(LabelType.tx, utxo.txid);
  final frozen = cubit.state.isFrozen(utxo);

  Widget field(String name, String value, {Color? color}) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          name,
          style: c.fonts.labelSmall!.copyWith(color: c.colours.onSurface),
        ),
        SelectableText(
          value,
          style: c.fonts.bodySmall!.copyWith(
            color: color ?? c.colours.onSurface,
          ),
        ),
      ],
    ),
  );

  Widget action(BuildContext sheet, String text, VoidCallback onPressed) =>
      ColoredBox(
        color: c.colours.surface,
        child: CupertinoActionSheetAction(
          onPressed: () {
            Navigator.pop(sheet);
            onPressed();
          },
          child: Text(
            text,
            style: c.fonts.labelLarge!.copyWith(color: c.colours.primary),
          ),
        ),
      );

  showCupertinoModalPopup(
    context: c,
    builder: (sheet) => CupertinoActionSheet(
      title: Text(
        'COIN DETAILS',
        style: c.fonts.titleLarge!.copyWith(color: c.colours.onPrimary),
      ),
      message: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(2),
          color: c.colours.surface,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            field('AMOUNT', '${utxo.value} sats'),
            field('COIN LABEL', coinLabel ?? '—'),
            field('ADDRESS LABEL', addrLabel ?? '—'),
            field('TRANSACTION LABEL', txLabel ?? '—'),
            field('OUTPOINT', utxo.outpoint, color: c.colours.primary),
            field('ADDRESS', utxo.address),
            field(
              'KEYCHAIN',
              '${utxo.isChange ? 'Change' : 'Receive'} '
                  '#${utxo.derivationIndex}',
            ),
            field(
              'STATUS',
              utxo.isConfirmed
                  ? 'Confirmed at block ${utxo.height}'
                  : 'Unconfirmed',
            ),
            if (frozen)
              field(
                'SPENDING',
                'Frozen: this coin will not be spent until you unfreeze it.',
                color: c.colours.error,
              ),
          ],
        ),
      ),
      actions: [
        action(
          sheet,
          frozen ? 'Unfreeze coin' : 'Freeze coin (do not spend)',
          () => cubit.setFrozen(utxo, !frozen),
        ),
        action(
          sheet,
          'Label coin',
          () => editLabel(
            c,
            type: LabelType.output,
            ref: utxo.outpoint,
            title: 'COIN LABEL',
          ),
        ),
        action(
          sheet,
          'Label address',
          () => editLabel(
            c,
            type: LabelType.addr,
            ref: utxo.address,
            title: 'ADDRESS LABEL',
          ),
        ),
      ],
      cancelButton: ColoredBox(
        color: c.colours.surface,
        child: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(sheet),
          child: Text(
            'BACK',
            style: c.fonts.labelLarge!.copyWith(color: c.colours.onSurface),
          ),
        ),
      ),
    ),
  );
}
