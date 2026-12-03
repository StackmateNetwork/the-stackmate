import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sats/cubit/access/app_unlock.dart';
import 'package:sats/pkg/extensions.dart';
import 'package:sats/ui/component/Pin/PinEntry.dart';

/// Covers the app until the PIN is entered. Back can't leave it.
class PinUnlockScreen extends StatelessWidget {
  const PinUnlockScreen({super.key});

  @override
  Widget build(BuildContext c) {
    final s = c.watch<AppUnlockCubit>().state;
    final cubit = c.read<AppUnlockCubit>();

    return PopScope(
      canPop: false,
      child: BlocListener<AppUnlockCubit, AppUnlockState>(
        listenWhen: (p, n) => !p.isUnlocked && n.isUnlocked,
        listener: (context, _) {
          if (context.canPop()) {
            context.pop();
          } else {
            context.go('/');
          }
        },
        child: Scaffold(
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: s.status == UnlockStatus.failure
                    ? Text(
                        'Unable to load security settings. '
                        'Please restart the app.',
                        textAlign: TextAlign.center,
                        style: c.fonts.bodyMedium!.copyWith(
                          color: c.colours.error,
                        ),
                      )
                    : Column(
                        children: [
                          Image.asset(
                            'assets/icon/sm92.png',
                            width: 200,
                            height: 100,
                          ),
                          const SizedBox(height: 16),
                          PinEntry(
                            title: 'Authentication',
                            subtitle: 'Enter your PIN code to unlock',
                            pin: s.pin,
                            keyboard: s.keyboard,
                            obscure: s.obscure,
                            enabled: s.canType,
                            busy: s.status == UnlockStatus.verifying,
                            message: pinAttemptMessage(
                              timeoutSeconds: s.timeoutSeconds,
                              showError: s.showError,
                              failedAttempts: s.failedAttempts,
                            ),
                            onDigit: cubit.digitAdded,
                            onBackspace: cubit.digitRemoved,
                            onObscureToggled: cubit.obscureToggled,
                            submitLabel: 'Unlock',
                            onSubmit: s.canSubmit ? cubit.submit : null,
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
