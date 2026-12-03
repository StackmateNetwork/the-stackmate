import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sats/cubit/access/pin_service.dart';
import 'package:sats/cubit/access/pin_setting.dart';
import 'package:sats/cubit/logger.dart';

import 'fakes.dart';

class _MockLogger extends Mock implements Logger {}

void main() {
  late PinService pins;
  late bool backedUp;
  late int changes;

  setUp(() {
    pins = PinService(MemoryPinStore(), LegacyStore(), clock: FakeClock().call);
    backedUp = true;
    changes = 0;
  });

  Future<PinSettingCubit> build() async {
    final logger = _MockLogger();
    when(() => logger.logException(any(), any(), any()))
        .thenAnswer((_) async {});
    final cubit = PinSettingCubit(
      pins,
      logger,
      seedsBackedUp: () async => backedUp,
      onPinChanged: () => changes++,
    );
    await pumpEventQueue();
    addTearDown(cubit.close);
    return cubit;
  }

  void type(PinSettingCubit c, String digits) {
    for (final d in digits.split('')) {
      c.digitAdded(int.parse(d));
    }
  }

  test('a first PIN needs every seed backed up', () async {
    backedUp = false;
    final cubit = await build();
    expect(cubit.state.status, PinSettingStatus.settings);
    await cubit.createStarted();
    expect(cubit.state.status, PinSettingStatus.backupRequired);
    expect((await pins.status()).hasPin, isFalse);
  });

  test('choose and confirm sets the PIN', () async {
    final cubit = await build();
    await cubit.createStarted();
    expect(cubit.state.status, PinSettingStatus.choose);
    type(cubit, '135790');
    cubit.pinChosen();
    expect(cubit.state.status, PinSettingStatus.confirm);
    expect(cubit.state.entry, isEmpty);
    type(cubit, '135790');
    await cubit.pinConfirmed();
    expect(cubit.state.status, PinSettingStatus.success);
    expect(changes, 1);
    expect(await pins.check('135790'), isA<PinAccepted>());
  });

  test('a mismatch starts over and saves nothing', () async {
    final cubit = await build();
    await cubit.createStarted();
    type(cubit, '1357');
    cubit.pinChosen();
    type(cubit, '1358');
    await cubit.pinConfirmed();
    expect(cubit.state.status, PinSettingStatus.choose);
    expect(cubit.state.showMismatch, isTrue);
    expect(cubit.state.pin, isEmpty);
    expect((await pins.status()).hasPin, isFalse);
  });

  test('with a PIN set, the current one is asked first', () async {
    await pins.set('1234');
    final cubit = await build();
    expect(cubit.state.status, PinSettingStatus.unlock);

    type(cubit, '0000');
    await cubit.unlockSubmitted();
    expect(cubit.state.status, PinSettingStatus.unlock);
    expect(cubit.state.showError, isTrue);

    type(cubit, '1234');
    await cubit.unlockSubmitted();
    expect(cubit.state.status, PinSettingStatus.settings);
  });

  test('changing a PIN skips the backup check', () async {
    await pins.set('1234');
    backedUp = false;
    final cubit = await build();
    type(cubit, '1234');
    await cubit.unlockSubmitted();
    await cubit.createStarted();
    expect(cubit.state.status, PinSettingStatus.choose);
  });

  test('remove deletes the PIN', () async {
    await pins.set('1234');
    final cubit = await build();
    type(cubit, '1234');
    await cubit.unlockSubmitted();
    await cubit.deleteRequested();
    expect(cubit.state.status, PinSettingStatus.deleted);
    expect(changes, 1);
    expect((await pins.status()).hasPin, isFalse);
  });

  test('cannot remove without entering the current PIN', () async {
    await pins.set('1234');
    final cubit = await build();
    await cubit.deleteRequested();
    expect((await pins.status()).hasPin, isTrue);
  });
}
