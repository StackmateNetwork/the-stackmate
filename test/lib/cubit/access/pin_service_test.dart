import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:sats/cubit/access/pin_policy.dart';
import 'package:sats/cubit/access/pin_service.dart';
import 'package:sats/model/legacy_pin.dart';

import 'fakes.dart';

void main() {
  late MemoryPinStore store;
  late LegacyStore legacy;
  late FakeClock clock;
  late PinService pins;

  setUp(() {
    store = MemoryPinStore();
    legacy = LegacyStore();
    clock = FakeClock();
    pins = PinService(store, legacy, clock: clock.call);
  });

  test('no PIN set: anything is accepted', () async {
    expect((await pins.status()).hasPin, isFalse);
    expect(await pins.check('0000'), isA<PinAccepted>());
  });

  test('stores an Argon2id hash, never the PIN', () async {
    await pins.set('482915');
    final json = jsonEncode(store.credential!.toJson());
    expect(json, isNot(contains('482915')));
    expect(store.credential!.scheme, 'argon2id-v19');
    expect(store.credential!.verifier, hasLength(32));
    expect(store.credential!.salt, hasLength(16));
  });

  test('the same PIN gets a different salt each time', () async {
    await pins.set('1234');
    final first = store.credential!.salt;
    await pins.set('1234');
    expect(store.credential!.salt, isNot(first));
  });

  test('accepts the right PIN and rejects a wrong one', () async {
    await pins.set('1234');
    expect(await pins.check('1234'), isA<PinAccepted>());
    final wrong = await pins.check('4321');
    expect(wrong, isA<PinRejected>());
    expect((wrong as PinRejected).failedAttempts, 1);
  });

  test('only 4 to 8 digits can be set', () async {
    for (final bad in ['123', '123456789', '12a4', '']) {
      expect(() => pins.set(bad), throwsArgumentError, reason: bad);
    }
    await pins.set('12345678');
    expect(await pins.check('12345678'), isA<PinAccepted>());
  });

  test('three free attempts, then 30 s more per wrong entry', () async {
    expect(PinPolicy.cooldownAfter(3), Duration.zero);
    expect(PinPolicy.cooldownAfter(4), const Duration(seconds: 30));
    expect(PinPolicy.cooldownAfter(6), const Duration(seconds: 90));

    await pins.set('1234');
    for (var i = 1; i <= 3; i++) {
      final r = await pins.check('0000') as PinRejected;
      expect(r.cooldown, Duration.zero);
    }
    final fourth = await pins.check('0000') as PinRejected;
    expect(fourth.cooldown, const Duration(seconds: 30));

    // Even the right PIN waits out the cooldown, and it isn't counted.
    final early = await pins.check('1234');
    expect(early, isA<PinCoolingDown>());
    expect(store.attempts.failedAttempts, 4);

    clock.advance(const Duration(seconds: 30));
    expect(await pins.check('1234'), isA<PinAccepted>());
    expect(store.attempts.failedAttempts, 0);
    expect((await pins.status()).cooldown, Duration.zero);
  });

  test('the counter survives a restart', () async {
    await pins.set('1234');
    for (var i = 0; i < 4; i++) {
      await pins.check('0000');
    }
    final restarted = PinService(store, legacy, clock: clock.call);
    final status = await restarted.status();
    expect(status.failedAttempts, 4);
    expect(status.cooldown, const Duration(seconds: 30));
  });

  test('remove clears the PIN and the counter', () async {
    await pins.set('1234');
    await pins.check('0000');
    await pins.remove();
    final status = await pins.status();
    expect(status.hasPin, isFalse);
    expect(status.failedAttempts, 0);
  });

  group('legacy plain-text PIN', () {
    test('is hashed and deleted, and still unlocks', () async {
      legacy.pin = const LegacyPin(
        value: '2580',
        attemptsLeft: 3,
        lastFailure: 0,
        isLocked: false,
      );
      await pins.migrateLegacy();
      expect(legacy.pin, isNull);
      expect(store.credential, isNotNull);
      expect(store.attempts.failedAttempts, 0);
      expect(await pins.check('2580'), isA<PinAccepted>());
    });

    test('keeps its failed attempts and lockout', () async {
      legacy.pin = const LegacyPin(
        value: '2580',
        attemptsLeft: 0,
        lastFailure: 1,
        isLocked: true,
        lockouts: 1,
      );
      await pins.migrateLegacy();
      final status = await pins.status();
      expect(status.failedAttempts, 6);
      expect(status.cooldown, const Duration(seconds: 90));
    });

    test('does not overwrite a PIN that is already hashed', () async {
      await pins.set('1111');
      legacy.pin = const LegacyPin(
        value: '2580',
        attemptsLeft: 3,
        lastFailure: 0,
        isLocked: false,
      );
      await pins.migrateLegacy();
      expect(legacy.pin, isNull);
      expect(await pins.check('1111'), isA<PinAccepted>());
    });

    test('nothing to migrate is a no-op', () async {
      await pins.migrateLegacy();
      expect(store.credential, isNull);
    });
  });
}
