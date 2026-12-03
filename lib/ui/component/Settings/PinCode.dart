import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sats/cubit/access/app_unlock.dart';
import 'package:sats/pkg/extensions.dart';

class SetPinCode extends StatelessWidget {
  const SetPinCode({super.key});

  @override
  Widget build(BuildContext c) {
    final hasPin = c.select((AppUnlockCubit u) => u.state.hasPin);
    return ElevatedButton(
      onPressed: () => c.push('/pin-settings'),
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: c.colours.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
      ),
      child: Container(
        height: 80,
        padding: const EdgeInsets.only(top: 16, bottom: 16),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'PIN code'.toUpperCase(),
                  style: c.fonts.labelLarge!.copyWith(
                    color: c.colours.onPrimary,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  hasPin ? 'On' : 'Off',
                  style: c.fonts.bodySmall!.copyWith(
                    color: c.colours.primary,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Icon(Icons.lock_outline, size: 24, color: c.colours.secondary),
          ],
        ),
      ),
    );
  }
}
