import 'dart:convert';
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';

import 'package:pointycastle/export.dart';
import 'package:sats/model/pin_credential.dart';

/// Hashes PINs with Argon2id, off the UI isolate.
abstract final class PinHasher {
  static const scheme = 'argon2id-v19';

  // OWASP's baseline for Argon2id. Stored with each credential, so these
  // can be raised later without breaking existing PINs.
  static const memoryKib = 19456;
  static const iterations = 2;
  static const lanes = 1;
  static const _saltLength = 16;
  static const _hashLength = 32;

  static Future<PinCredential> create(String pin) async {
    final random = Random.secure();
    final salt = Uint8List.fromList(
      List.generate(_saltLength, (_) => random.nextInt(256)),
    );
    final verifier = await _derive(pin, salt, memoryKib, iterations, lanes);
    return PinCredential(
      scheme: scheme,
      memoryKib: memoryKib,
      iterations: iterations,
      lanes: lanes,
      salt: salt,
      verifier: verifier,
    );
  }

  static Future<bool> verify(String pin, PinCredential credential) async {
    if (credential.scheme != scheme) {
      throw StateError('Unknown PIN scheme ${credential.scheme}');
    }
    final hash = await _derive(
      pin,
      credential.salt,
      credential.memoryKib,
      credential.iterations,
      credential.lanes,
    );
    return constantTimeEquals(hash, credential.verifier);
  }

  /// Compares without returning early, so timing reveals nothing.
  static bool constantTimeEquals(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a[i] ^ b[i];
    }
    return diff == 0;
  }

  static Future<Uint8List> _derive(
    String pin,
    Uint8List salt,
    int memoryKib,
    int iterations,
    int lanes,
  ) => Isolate.run(() {
    final input = Uint8List.fromList(utf8.encode(pin));
    try {
      final generator = Argon2BytesGenerator()
        ..init(
          Argon2Parameters(
            Argon2Parameters.ARGON2_id,
            salt,
            desiredKeyLength: _hashLength,
            iterations: iterations,
            memory: memoryKib,
            lanes: lanes,
          ),
        );
      return generator.process(input);
    } finally {
      input.fillRange(0, input.length, 0);
    }
  });
}
