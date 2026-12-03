import 'package:sats/model/pin_credential.dart';

/// Where the PIN hash and the failed-attempt counter live.
abstract class IPinStore {
  Future<PinCredential?> readCredential();
  Future<void> writeCredential(PinCredential credential);
  Future<PinAttempts> readAttempts();
  Future<void> writeAttempts(PinAttempts attempts);

  /// Removes the credential and the attempt counter.
  Future<void> clear();
}
