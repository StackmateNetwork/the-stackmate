import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sats/cubit/access/app_unlock.dart';
import 'package:sats/cubit/access/pin_service.dart';
import 'package:sats/cubit/logger.dart';

import 'fakes.dart';

class _MockLogger extends Mock implements Logger {}

void main() {
  late PinService pins;
  late AppUnlockCubit cubit;

  setUp(() {
    pins = PinService(MemoryPinStore(), LegacyStore(), clock: FakeClock().call);
    final logger = _MockLogger();
    when(() => logger.logException(any(), any(), any()))
        .thenAnswer((_) async {});
    cubit = AppUnlockCubit(pins, logger);
  });

  tearDown(() => cubit.close());

  void type(String digits) {
    for (final d in digits.split('')) {
      cubit.digitAdded(int.parse(d));
    }
  }

  test('without a PIN the app opens unlocked', () async {
    await cubit.start();
    expect(cubit.state.isUnlocked, isTrue);
    expect(cubit.state.hasPin, isFalse);
  });

  test('with a PIN it starts locked on a shuffled keypad', () async {
    await pins.set('1234');
    await cubit.start();
    expect(cubit.state.status, UnlockStatus.locked);
    expect(cubit.state.keyboard.toSet(), {0, 1, 2, 3, 4, 5, 6, 7, 8, 9});
    expect(cubit.state.obscure, isTrue);
  });

  test('a wrong PIN shows an error, the right one unlocks', () async {
    await pins.set('1234');
    await cubit.start();

    type('9999');
    await cubit.submit();
    expect(cubit.state.status, UnlockStatus.locked);
    expect(cubit.state.showError, isTrue);
    expect(cubit.state.failedAttempts, 1);
    expect(cubit.state.pin, isEmpty);

    type('1234');
    expect(cubit.state.showError, isFalse);
    await cubit.submit();
    expect(cubit.state.isUnlocked, isTrue);
  });

  test('takes at most 8 digits and needs at least 4', () async {
    await pins.set('1234');
    await cubit.start();
    type('123');
    expect(cubit.state.canSubmit, isFalse);
    type('456789');
    expect(cubit.state.pin, '12345678');
    cubit.digitRemoved();
    expect(cubit.state.pin, '1234567');
  });

  test('the 4th wrong entry starts a countdown that blocks typing', () async {
    await pins.set('1234');
    await cubit.start();
    for (var i = 0; i < 4; i++) {
      type('0000');
      await cubit.submit();
    }
    expect(cubit.state.timeoutSeconds, 30);
    type('1');
    expect(cubit.state.pin, isEmpty);
  });

  test('lock() locks again only when a PIN is set', () async {
    await cubit.start();
    await cubit.lock();
    expect(cubit.state.isUnlocked, isTrue);

    await pins.set('1234');
    await cubit.pinChanged();
    expect(cubit.state.hasPin, isTrue);
    expect(cubit.state.isUnlocked, isTrue);
    await cubit.lock();
    expect(cubit.state.status, UnlockStatus.locked);
  });
}
