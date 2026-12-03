import 'package:material_ui/material_ui.dart';
import 'package:pattern_formatter/pattern_formatter.dart';
import 'package:sats/cubit/wallet/send.dart';
import 'package:sats/pkg/extensions.dart';
import 'package:sats/ui/component/Send/CoinSelect.dart';

class AmountRow extends StatefulWidget {
  const AmountRow({super.key});

  @override
  State<AmountRow> createState() => _AmountRowState();
}

class _AmountRowState extends State<AmountRow> {
  late TextEditingController _controller;

  @override
  void initState() {
    _controller = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext c) {
    final amount = c.select((SendCubit sc) => sc.state.amount);
    final isSweep = c.select((SendCubit sc) => sc.state.sweepWallet);
    final available = c.select((SendCubit sc) => sc.state.available);
    final manual = c.select((SendCubit sc) => sc.state.manualSelection);

    if (amount != _controller.text) _controller.text = amount;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        IgnorePointer(
          ignoring: isSweep,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 300),
            opacity: isSweep ? 0.5 : 1,
            child: TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              inputFormatters: [ThousandsFormatter()],
              style: TextStyle(color: c.colours.onSurface, fontSize: 24),
              decoration: InputDecoration(
                suffixIcon: IconButton(
                  onPressed: () => c.read<SendCubit>().amountChanged(''),
                  icon: const Icon(Icons.clear),
                ),
                hintText: isSweep
                    ? (manual
                          ? 'ALL SELECTED COINS WILL BE SENT'
                          : 'WALLET WILL BE EMPTIED')
                    : 'Amount in SATS'.toUpperCase(),
                hintStyle: isSweep
                    ? TextStyle(color: c.colours.onSurface)
                    : null,
              ),
              onChanged: (t) {
                if (!isSweep) c.read<SendCubit>().amountChanged(t);
              },
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              isSweep
                  ? '    BTC: ' + available.toBtc()
                  : '    BTC: ' + amount.toBtc(),
              style: c.fonts.bodySmall!.copyWith(
                color: c.colours.onSurface.withValues(alpha: 0.7),
              ),
            ),
            TextButton(
              onPressed: () {
                c.read<SendCubit>().toggleSweep();
              },
              child: Text(
                isSweep
                    ? 'Change amount'.toUpperCase()
                    : (manual ? 'Send all selected' : 'Sweep Wallet')
                          .toUpperCase(),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const CoinSelectRow(),
        const SizedBox(height: 68),
        SizedBox(
          height: 52,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              foregroundColor: c.colours.surface,
              backgroundColor: c.colours.primary,
            ),
            onPressed: amount.isEmpty && !isSweep
                ? null
                : () => c.read<SendCubit>().amountConfirmedClicked(),
            child: const Text('CONFIRM'),
          ),
        ),
      ],
    );
  }
}
