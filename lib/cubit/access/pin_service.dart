import 'dart:math';

import 'package:sats/cubit/access/pin_policy.dart';
import 'package:sats/model/legacy_pin.dart';
import 'package:sats/model/pin_credential.dart';
import 'package:sats/pkg/interface/pin_store.dart';
import 'package:sats/pkg/interface/storage.dart';
import 'package:sats/pkg/pin_hasher.dart';
import 'package:sats/pkg/storage.dart';

/// The outcome of checking a PIN.
sealed class PinCheck {
  const PinCheck();
}

class PinAccepted extends PinCheck {
  const PinAccepted();
}

class PinRejected extends PinCheck {
  const PinRejected({required this.failedAttempts, required this.cooldown});
  final int failedAttempts;
  final Duration cooldown;
}

/// Entries are refused until [remaining] has passed.
class PinCoolingDown extends PinCheck {
  const PinCoolingDown({required this.failedAttempts, required this.remaining});
  final int failedAttempts;
  final Duration remaining;
}

/// Whether a PIN is set, and the state of the attempt counter.
class PinStatus {
  const PinStatus({
    required this.hasPin,
    required this.failedAttempts,
    required this.cooldown,
  });
  final bool hasPin;
  final int failedAttempts;
  final Duration cooldown;
}

/// Sets, checks and removes the app PIN. The unlock screen and the PIN
/// settings share one attempt counter through this.
class PinService {
  PinService(this._store, this._legacy, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final IPinStore _store;
  final IStorage _legacy;
  final DateTime Function() _clock;

  int get _now => _clock().millisecondsSinceEpoch;

  Future<PinStatus> status() async {
    final credential = await _store.readCredential();
    final attempts = await _store.readAttempts();
    return PinStatus(
      hasPin: credential != null,
      failedAttempts: attempts.failedAttempts,
      cooldown: _remaining(attempts),
    );
  }

  Duration _remaining(PinAttempts a) =>
      Duration(milliseconds: max(0, a.lockedUntil - _now));

  Future<PinCheck> check(String pin) async {
    final credential = await _store.readCredential();
    if (credential == null) return const PinAccepted();

    final attempts = await _store.readAttempts();
    final remaining = _remaining(attempts);
    if (remaining > Duration.zero) {
      return PinCoolingDown(
        failedAttempts: attempts.failedAttempts,
        remaining: remaining,
      );
    }

    // Count the attempt before hashing, so killing the app mid-check
    // doesn't give a free guess.
    final failed = attempts.failedAttempts + 1;
    final cooldown = PinPolicy.cooldownAfter(failed);
    await _store.writeAttempts(
      PinAttempts(
        failedAttempts: failed,
        lockedUntil: _now + cooldown.inMilliseconds,
      ),
    );

    if (PinPolicy.isValid(pin) && await PinHasher.verify(pin, credential)) {
      await _store.writeAttempts(PinAttempts.none);
      return const PinAccepted();
    }
    return PinRejected(failedAttempts: failed, cooldown: cooldown);
  }

  /// Sets or replaces the PIN and clears the attempt counter.
  Future<void> set(String pin) async {
    if (!PinPolicy.isValid(pin)) {
      throw ArgumentError(
        'PIN must be ${PinPolicy.minLength} to ${PinPolicy.maxLength} digits',
      );
    }
    await _store.writeCredential(await PinHasher.create(pin));
    await _store.writeAttempts(PinAttempts.none);
  }

  Future<void> remove() => _store.clear();

  /// Moves a plain-text PIN from before PINs were hashed into a hashed
  /// credential, keeping its failed attempts, then deletes the old record.
  Future<void> migrateLegacy() async {
    final old = _legacy.getItem<LegacyPin>(StoreKeys.Pin.name, 0).result;
    if (old == null || old.value.isEmpty) return;

    if (await _store.readCredential() == null) {
      await _store.writeCredential(await PinHasher.create(old.value));
      // Old PINs allowed three entries per round between lockouts.
      final int usedThisRound = min(3, max(0, 3 - old.attemptsLeft));
      final int failed = usedThisRound + 3 * max(0, old.lockouts);
      await _store.writeAttempts(
        PinAttempts(
          failedAttempts: failed,
          lockedUntil: old.isLocked
              ? _now + PinPolicy.cooldownAfter(failed).inMilliseconds
              : 0,
        ),
      );
    }
    final deleted = _legacy.deleteItemAt<LegacyPin>(StoreKeys.Pin.name, 0);
    if (deleted.hasError) throw deleted.error!;
  }
}
