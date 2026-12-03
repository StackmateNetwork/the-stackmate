import 'dart:convert';

import 'package:sats/model/pin_credential.dart';
import 'package:sats/pkg/interface/pin_store.dart';
import 'package:sats/pkg/secure-storage.dart';

/// Keeps the PIN hash and attempt counter in the platform keystore.
class SecurePinStore implements IPinStore {
  SecurePinStore(this._storage);

  final SStorage _storage;

  static const credentialKey = 'pin.credential';
  static const attemptsKey = 'pin.attempts';

  Future<Map<String, dynamic>?> _read(String key) async {
    final value = await _storage.getValue(key);
    if (value.hasError) {
      if (value.error == noKeyError) return null;
      throw value.error!;
    }
    return jsonDecode(value.result!) as Map<String, dynamic>;
  }

  Future<void> _write(String key, Map<String, dynamic> json) async {
    final saved = await _storage.saveValue(key: key, value: jsonEncode(json));
    if (saved.hasError) throw saved.error!;
  }

  @override
  Future<PinCredential?> readCredential() async {
    final json = await _read(credentialKey);
    return json == null ? null : PinCredential.fromJson(json);
  }

  @override
  Future<void> writeCredential(PinCredential credential) =>
      _write(credentialKey, credential.toJson());

  @override
  Future<PinAttempts> readAttempts() async {
    final json = await _read(attemptsKey);
    return json == null ? PinAttempts.none : PinAttempts.fromJson(json);
  }

  @override
  Future<void> writeAttempts(PinAttempts attempts) =>
      _write(attemptsKey, attempts.toJson());

  @override
  Future<void> clear() async {
    for (final key in [credentialKey, attemptsKey]) {
      final deleted = await _storage.deleteValue(key);
      if (deleted.hasError) throw deleted.error!;
    }
  }
}
