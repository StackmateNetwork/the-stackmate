import 'dart:convert';
import 'dart:typed_data';

/// What is stored to check a PIN: an Argon2id hash of it, never the PIN.
class PinCredential {
  const PinCredential({
    required this.scheme,
    required this.memoryKib,
    required this.iterations,
    required this.lanes,
    required this.salt,
    required this.verifier,
  });

  factory PinCredential.fromJson(Map<String, dynamic> json) => PinCredential(
    scheme: json['scheme'] as String,
    memoryKib: json['m'] as int,
    iterations: json['t'] as int,
    lanes: json['p'] as int,
    salt: base64Decode(json['salt'] as String),
    verifier: base64Decode(json['verifier'] as String),
  );

  /// Identifies the hash function, e.g. `argon2id-v19`.
  final String scheme;
  final int memoryKib;
  final int iterations;
  final int lanes;
  final Uint8List salt;

  /// The hash of the PIN with [salt].
  final Uint8List verifier;

  Map<String, dynamic> toJson() => {
    'scheme': scheme,
    'm': memoryKib,
    't': iterations,
    'p': lanes,
    'salt': base64Encode(salt),
    'verifier': base64Encode(verifier),
  };
}

/// Failed PIN entries since the last correct one, and when the next entry
/// is allowed.
class PinAttempts {
  const PinAttempts({required this.failedAttempts, required this.lockedUntil});

  factory PinAttempts.fromJson(Map<String, dynamic> json) => PinAttempts(
    failedAttempts: json['failed'] as int,
    lockedUntil: json['lockedUntil'] as int,
  );

  static const none = PinAttempts(failedAttempts: 0, lockedUntil: 0);

  final int failedAttempts;

  /// Epoch milliseconds; no entry is checked before then.
  final int lockedUntil;

  Map<String, dynamic> toJson() => {
    'failed': failedAttempts,
    'lockedUntil': lockedUntil,
  };
}
