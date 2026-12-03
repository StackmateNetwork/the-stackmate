import 'package:sats/model/legacy_pin.dart';
import 'package:sats/model/pin_credential.dart';
import 'package:sats/model/result.dart';
import 'package:sats/pkg/interface/pin_store.dart';
import 'package:sats/pkg/interface/storage.dart';

class MemoryPinStore implements IPinStore {
  PinCredential? credential;
  PinAttempts attempts = PinAttempts.none;

  @override
  Future<PinCredential?> readCredential() async => credential;

  @override
  Future<void> writeCredential(PinCredential c) async => credential = c;

  @override
  Future<PinAttempts> readAttempts() async => attempts;

  @override
  Future<void> writeAttempts(PinAttempts a) async => attempts = a;

  @override
  Future<void> clear() async {
    credential = null;
    attempts = PinAttempts.none;
  }
}

/// The Hive store as far as the old PIN record goes.
class LegacyStore implements IStorage {
  LegacyStore([this.pin]);
  LegacyPin? pin;

  @override
  R<T> getItem<T>(String cls, int idx) =>
      pin == null ? const R(error: 'empty') : R(result: pin as T);

  @override
  R<bool> deleteItemAt<T>(String cls, int idx) {
    pin = null;
    return const R(result: true);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

/// A clock tests can move forward.
class FakeClock {
  DateTime now = DateTime(2026, 12, 4, 12);
  DateTime call() => now;
  void advance(Duration d) => now = now.add(d);
}
