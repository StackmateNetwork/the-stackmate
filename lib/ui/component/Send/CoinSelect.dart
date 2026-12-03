import 'package:material_ui/material_ui.dart';
import 'package:sats/cubit/preferences.dart';
import 'package:sats/cubit/wallet/send.dart';
import 'package:sats/model/utxo.dart';
import 'package:sats/pkg/extensions.dart';
import 'package:sats/ui/component/common/BitcoinDisplayMedium.dart';

/// Shows which coins the send will spend, and lets the user pick them.
class CoinSelectRow extends StatelessWidget {
  const CoinSelectRow({super.key});

  @override
  Widget build(BuildContext c) {
    final hasCoins = c.select((SendCubit sc) => sc.state.utxos.isNotEmpty);
    final manual = c.select((SendCubit sc) => sc.state.manualSelection);
    final count = c.select((SendCubit sc) => sc.state.selected.length);
    final frozen = c.select((SendCubit sc) => sc.state.frozenOutpoints.length);
    final available = c.select((SendCubit sc) => sc.state.available);
    if (!hasCoins) return const SizedBox.shrink();

    final String summary;
    if (manual) {
      summary = '$count coin${count == 1 ? '' : 's'} selected';
    } else if (frozen > 0) {
      summary = 'Automatic, $frozen frozen';
    } else {
      summary = 'Automatic';
    }

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'COINS: ${summary.toUpperCase()}',
                style: c.fonts.labelSmall!.copyWith(color: c.colours.onSurface),
              ),
              const SizedBox(height: 4),
              Text(
                'Available: $available sats',
                style: c.fonts.bodySmall!.copyWith(
                  color: c.colours.onSurface.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: () => _showCoinPicker(c),
          child: const Text('CHOOSE'),
        ),
      ],
    );
  }
}

void _showCoinPicker(BuildContext c) {
  final cubit = c.read<SendCubit>();
  showModalBottomSheet<void>(
    context: c,
    isScrollControlled: true,
    backgroundColor: c.colours.surface,
    builder: (_) =>
        BlocProvider.value(value: cubit, child: const _CoinPicker()),
  );
}

class _CoinPicker extends StatelessWidget {
  const _CoinPicker();

  @override
  Widget build(BuildContext c) {
    final state = c.watch<SendCubit>().state;
    final unit = c.select((PreferencesCubit p) => p.state.preferredBitcoinUnit);
    final incognito = c.select((PreferencesCubit p) => p.state.incognito);

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(c).height * 0.8,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 8, 0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'SELECT COINS TO SPEND',
                      style: c.fonts.labelSmall!.copyWith(
                        color: c.colours.onSurface,
                      ),
                    ),
                  ),
                  if (state.manualSelection)
                    TextButton(
                      onPressed: () => c.read<SendCubit>().clearCoinSelection(),
                      child: const Text('AUTOMATIC'),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                state.manualSelection
                    ? 'Only the selected coins will be spent: '
                          '${state.selectedTotal} sats.'
                    : 'No coins selected: the wallet picks them, '
                          'skipping frozen coins.',
                style: c.fonts.bodySmall!.copyWith(
                  color: c.colours.onSurface.withValues(alpha: 0.7),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final u in state.utxos)
                    _CoinTile(
                      utxo: u,
                      label: state.coinLabel(u),
                      frozen: state.frozen.contains(u.outpoint),
                      selected: state.selected.contains(u.outpoint),
                      unit: unit,
                      incognito: incognito,
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: c.colours.surface,
                    backgroundColor: c.colours.primary,
                  ),
                  onPressed: () => Navigator.pop(c),
                  child: const Text('DONE'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CoinTile extends StatelessWidget {
  const _CoinTile({
    required this.utxo,
    required this.label,
    required this.frozen,
    required this.selected,
    required this.unit,
    required this.incognito,
  });

  final Utxo utxo;
  final String? label;
  final bool frozen;
  final bool selected;
  final String unit;
  final bool incognito;

  @override
  Widget build(BuildContext c) {
    final details = [
      utxo.outpointShort(),
      if (frozen) 'FROZEN',
      if (utxo.isChange) 'CHANGE',
      if (!utxo.isConfirmed) 'UNCONFIRMED',
    ].join(' · ');

    return CheckboxListTile(
      value: selected,
      // Frozen coins must be unfrozen from the wallet's coin list first.
      onChanged: frozen
          ? null
          : (_) => c.read<SendCubit>().toggleCoin(utxo.outpoint),
      controlAffinity: ListTileControlAffinity.leading,
      title: Text(
        label ?? 'No label',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: c.fonts.titleSmall!.copyWith(
          color: c.colours.onSurface.withValues(alpha: frozen ? 0.5 : 1),
        ),
      ),
      subtitle: Text(
        details,
        style: c.fonts.bodySmall!.copyWith(
          color: frozen ? c.colours.error : c.colours.primary,
        ),
      ),
      secondary: incognito
          ? Text('••••', style: TextStyle(color: c.colours.onSurface))
          : BitcoinDisplayMedium(
              satsAmount: utxo.value.toString(),
              bitcoinUnit: unit,
            ),
    );
  }
}
