import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sats/cubit/access/app_unlock.dart';
import 'package:sats/cubit/access/pin_service.dart';
import 'package:sats/cubit/access/pin_setting.dart';
import 'package:sats/cubit/logger.dart';
import 'package:sats/cubit/master.dart';
import 'package:sats/pkg/_locator.dart';
import 'package:sats/pkg/extensions.dart';
import 'package:sats/ui/component/Pin/PinEntry.dart';

class PinSettingsScreen extends StatelessWidget {
  const PinSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final unlock = context.read<AppUnlockCubit>();
    final masterKey = context.read<MasterKeyCubit>();
    return BlocProvider(
      create: (_) => PinSettingCubit(
        locator<PinService>(),
        context.read<Logger>(),
        seedsBackedUp: masterKey.allSeedsBackedUp,
        onPinChanged: unlock.pinChanged,
      ),
      child: const _PinSettings(),
    );
  }
}

class _PinSettings extends StatelessWidget {
  const _PinSettings();

  @override
  Widget build(BuildContext c) {
    final s = c.watch<PinSettingCubit>().state;
    final cubit = c.read<PinSettingCubit>();

    final Widget body = switch (s.status) {
      PinSettingStatus.loading => const Center(
        child: CircularProgressIndicator(),
      ),
      PinSettingStatus.unlock => _entry(
        c,
        s,
        title: 'Enter current PIN',
        subtitle: 'Your PIN is needed to change or remove it',
        submitLabel: 'Continue',
        onSubmit: cubit.unlockSubmitted,
      ),
      PinSettingStatus.choose => _entry(
        c,
        s,
        title: s.hasPin ? 'Choose a new PIN' : 'Choose a PIN',
        message: s.showMismatch ? PinSettingCubit.mismatchError : null,
        submitLabel: 'Next',
        onSubmit: cubit.pinChosen,
      ),
      PinSettingStatus.confirm => _entry(
        c,
        s,
        title: 'Confirm your PIN',
        subtitle: 'Enter the same PIN again',
        submitLabel: 'Confirm',
        onSubmit: cubit.pinConfirmed,
      ),
      PinSettingStatus.working => const Center(
        child: CircularProgressIndicator(),
      ),
      PinSettingStatus.settings => _Options(hasPin: s.hasPin),
      PinSettingStatus.backupRequired => _Message(
        text: 'Please complete a wallet backup before setting a PIN.',
        button: 'Back up now',
        onPressed: () => c.push('/backup-master'),
        secondary: 'Not now',
        onSecondary: cubit.cancelled,
      ),
      PinSettingStatus.success => _Message(
        text: 'Your PIN is set. You will need it to open Stackmate.',
        button: 'Done',
        onPressed: () => c.pop(),
      ),
      PinSettingStatus.deleted => _Message(
        text: 'PIN removed. Stackmate opens without a PIN.',
        button: 'Done',
        onPressed: () => c.pop(),
      ),
      PinSettingStatus.failure => _Message(
        text: s.error,
        button: 'Close',
        onPressed: () => c.pop(),
        isError: true,
      ),
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('PIN code'),
        leading: BackButton(
          onPressed: () {
            if (s.status == PinSettingStatus.choose ||
                s.status == PinSettingStatus.confirm) {
              cubit.cancelled();
            } else {
              c.pop();
            }
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: body,
        ),
      ),
    );
  }

  Widget _entry(
    BuildContext c,
    PinSettingState s, {
    required String title,
    required String submitLabel,
    required VoidCallback onSubmit,
    String? subtitle,
    String? message,
  }) {
    final cubit = c.read<PinSettingCubit>();
    return PinEntry(
      title: title,
      subtitle: subtitle,
      pin: s.entry,
      keyboard: s.keyboard,
      obscure: s.obscure,
      enabled: s.canType,
      busy: s.status == PinSettingStatus.working,
      message:
          message ??
          pinAttemptMessage(
            timeoutSeconds: s.timeoutSeconds,
            showError: s.showError,
            failedAttempts: s.failedAttempts,
          ),
      onDigit: cubit.digitAdded,
      onBackspace: cubit.digitRemoved,
      onObscureToggled: cubit.obscureToggled,
      submitLabel: submitLabel,
      onSubmit: s.canSubmit ? onSubmit : null,
    );
  }
}

class _Options extends StatelessWidget {
  const _Options({required this.hasPin});

  final bool hasPin;

  @override
  Widget build(BuildContext c) {
    final cubit = c.read<PinSettingCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          hasPin
              ? 'A PIN is needed to open Stackmate, and again after '
                    'one minute in the background.'
              : 'Stackmate opens without a PIN. Set one to lock the app.',
          style: c.fonts.bodyMedium!.copyWith(color: c.colours.onSurface),
        ),
        const SizedBox(height: 24),
        SizedBox(
          height: 52,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              foregroundColor: c.colours.surface,
              backgroundColor: c.colours.primary,
            ),
            onPressed: cubit.createStarted,
            child: Text(hasPin ? 'CHANGE PIN' : 'SET PIN'),
          ),
        ),
        if (hasPin) ...[
          const SizedBox(height: 12),
          SizedBox(
            height: 52,
            child: OutlinedButton(
              onPressed: () async {
                final remove = await showDialog<bool>(
                  context: c,
                  builder: (d) => AlertDialog(
                    backgroundColor: c.colours.surface,
                    title: const Text('Remove PIN?'),
                    content: const Text(
                      'Anyone with this phone will be able to open your '
                      'wallets.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(d, false),
                        child: const Text('CANCEL'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(d, true),
                        child: const Text('REMOVE'),
                      ),
                    ],
                  ),
                );
                if (remove ?? false) await cubit.deleteRequested();
              },
              child: Text(
                'REMOVE PIN',
                style: TextStyle(color: c.colours.error),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({
    required this.text,
    required this.button,
    required this.onPressed,
    this.secondary,
    this.onSecondary,
    this.isError = false,
  });

  final String text;
  final String button;
  final VoidCallback onPressed;
  final String? secondary;
  final VoidCallback? onSecondary;
  final bool isError;

  @override
  Widget build(BuildContext c) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          text,
          style: c.fonts.bodyMedium!.copyWith(
            color: isError ? c.colours.error : c.colours.onSurface,
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          height: 52,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              foregroundColor: c.colours.surface,
              backgroundColor: c.colours.primary,
            ),
            onPressed: onPressed,
            child: Text(button.toUpperCase()),
          ),
        ),
        if (secondary != null)
          TextButton(
            onPressed: onSecondary,
            child: Text(secondary!.toUpperCase()),
          ),
      ],
    );
  }
}
