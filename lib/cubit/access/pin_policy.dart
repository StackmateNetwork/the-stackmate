import 'dart:async';
import 'dart:math';

/// The rules of the app PIN.
abstract final class PinPolicy {
  static const minLength = 4;
  static const maxLength = 8;

  /// Wrong entries allowed before a wait is imposed.
  static const freeAttempts = 3;

  /// Each wrong entry past [freeAttempts] adds this much to the wait.
  static const cooldownStep = Duration(seconds: 30);

  /// The app locks again after this long in the background.
  static const backgroundLockDelay = Duration(seconds: 60);

  static bool isValid(String pin) =>
      pin.length >= minLength &&
      pin.length <= maxLength &&
      RegExp(r'^\d+$').hasMatch(pin);

  /// The wait after the [failedAttempts]-th wrong entry: none for the first
  /// three, then 30 s, 60 s, 90 s and so on.
  static Duration cooldownAfter(int failedAttempts) =>
      cooldownStep * max(0, failedAttempts - freeAttempts);

  /// The ten digits in a random order, for a keypad that leaves no pattern.
  static List<int> shuffledDigits([Random? random]) =>
      List.generate(10, (i) => i)..shuffle(random ?? Random.secure());
}

/// Counts whole seconds down to zero.
class Countdown {
  Timer? _timer;

  void start(int seconds, void Function(int left) onTick) {
    cancel();
    if (seconds <= 0) return;
    var left = seconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      left--;
      onTick(left);
      if (left <= 0) t.cancel();
    });
  }

  void cancel() => _timer?.cancel();
}
