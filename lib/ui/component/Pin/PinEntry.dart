import 'package:material_ui/material_ui.dart';
import 'package:sats/cubit/access/pin_policy.dart';
import 'package:sats/pkg/extensions.dart';

/// "Incorrect PIN" or the cooldown countdown, whichever applies.
String? pinAttemptMessage({
  required int timeoutSeconds,
  required bool showError,
  required int failedAttempts,
}) {
  if (timeoutSeconds > 0) {
    return 'Too many failed attempts. Try again in $timeoutSeconds s.';
  }
  if (showError) {
    final word = failedAttempts == 1 ? 'failed attempt' : 'failed attempts';
    return 'Incorrect PIN. Please try again. ($failedAttempts $word)';
  }
  return null;
}

/// A title, the entered digits and a shuffled keypad.
class PinEntry extends StatelessWidget {
  const PinEntry({
    super.key,
    required this.title,
    required this.pin,
    required this.keyboard,
    required this.obscure,
    required this.onDigit,
    required this.onBackspace,
    required this.onObscureToggled,
    required this.submitLabel,
    required this.onSubmit,
    this.subtitle,
    this.message,
    this.busy = false,
    this.enabled = true,
  });

  final String title;
  final String? subtitle;
  final String pin;
  final List<int> keyboard;
  final bool obscure;
  final ValueChanged<int> onDigit;
  final VoidCallback onBackspace;
  final VoidCallback onObscureToggled;
  final String submitLabel;

  /// Null disables the button.
  final VoidCallback? onSubmit;

  /// An error or countdown shown under the digits.
  final String? message;
  final bool busy;
  final bool enabled;

  @override
  Widget build(BuildContext c) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title.toUpperCase(),
          textAlign: TextAlign.center,
          style: c.fonts.titleMedium!.copyWith(color: c.colours.onPrimary),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle ??
              'Enter ${PinPolicy.minLength} to ${PinPolicy.maxLength} digits',
          textAlign: TextAlign.center,
          style: c.fonts.bodySmall!.copyWith(
            color: c.colours.onSurface.withValues(alpha: 0.7),
          ),
        ),
        const SizedBox(height: 24),
        _PinDots(pin: pin, obscure: obscure),
        Center(
          child: TextButton.icon(
            onPressed: onObscureToggled,
            icon: Icon(obscure ? Icons.visibility : Icons.visibility_off),
            label: Text(obscure ? 'SHOW PIN' : 'HIDE PIN'),
          ),
        ),
        SizedBox(
          height: 40,
          child: message == null
              ? null
              : Text(
                  message!,
                  textAlign: TextAlign.center,
                  style: c.fonts.bodySmall!.copyWith(color: c.colours.error),
                ),
        ),
        PinPad(
          digits: keyboard,
          enabled: enabled && !busy,
          onDigit: onDigit,
          onBackspace: onBackspace,
        ),
        const SizedBox(height: 24),
        SizedBox(
          height: 52,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              foregroundColor: c.colours.surface,
              backgroundColor: c.colours.primary,
            ),
            onPressed: busy ? null : onSubmit,
            child: busy
                ? SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: c.colours.surface,
                    ),
                  )
                : Text(submitLabel.toUpperCase()),
          ),
        ),
      ],
    );
  }
}

class _PinDots extends StatelessWidget {
  const _PinDots({required this.pin, required this.obscure});

  final String pin;
  final bool obscure;

  @override
  Widget build(BuildContext c) {
    final slots = pin.length < PinPolicy.minLength
        ? PinPolicy.minLength
        : pin.length;
    return Semantics(
      label: '${pin.length} digits entered',
      child: SizedBox(
        height: 32,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < slots; i++)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: i < pin.length && !obscure
                    ? Text(
                        pin[i],
                        style: c.fonts.titleLarge!.copyWith(
                          color: c.colours.onPrimary,
                        ),
                      )
                    : Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: i < pin.length
                              ? c.colours.primary
                              : Colors.transparent,
                          border: Border.all(color: c.colours.primary),
                        ),
                      ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Ten digit keys in the order given, then a backspace key.
class PinPad extends StatelessWidget {
  const PinPad({
    super.key,
    required this.digits,
    required this.onDigit,
    required this.onBackspace,
    this.enabled = true,
  });

  final List<int> digits;
  final ValueChanged<int> onDigit;
  final VoidCallback onBackspace;
  final bool enabled;

  @override
  Widget build(BuildContext c) {
    Widget key({required Widget child, VoidCallback? onTap, String? label}) =>
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Semantics(
              button: true,
              label: label,
              child: InkWell(
                onTap: enabled ? onTap : null,
                borderRadius: BorderRadius.circular(4),
                child: SizedBox(height: 56, child: Center(child: child)),
              ),
            ),
          ),
        );

    Widget digit(int d) => key(
      label: '$d',
      onTap: () => onDigit(d),
      child: Text(
        '$d',
        style: c.fonts.headlineSmall!.copyWith(
          color: enabled
              ? c.colours.onPrimary
              : c.colours.onPrimary.withValues(alpha: 0.3),
        ),
      ),
    );

    if (digits.length != 10) return const SizedBox.shrink();
    return Column(
      children: [
        for (var row = 0; row < 3; row++)
          Row(children: [for (var i = 0; i < 3; i++) digit(digits[row * 3 + i])]),
        Row(
          children: [
            const Expanded(child: SizedBox()),
            digit(digits[9]),
            key(
              label: 'Delete',
              onTap: onBackspace,
              child: Icon(Icons.backspace, color: c.colours.onPrimary),
            ),
          ],
        ),
      ],
    );
  }
}
