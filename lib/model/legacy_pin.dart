// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce/hive_ce.dart';

part 'legacy_pin.freezed.dart';
part 'legacy_pin.g.dart';

/// The PIN record of Stackmate before PINs were hashed: the PIN in plain
/// text, in the `pin` Hive box.
///
/// Only read once, to migrate it to a hashed [PinCredential] and delete it.
/// The adapter must stay registered: Hive can't open the box of a device
/// that hasn't migrated yet without it.
@freezed
abstract class LegacyPin with _$LegacyPin {
  @HiveType(typeId: 9, adapterName: 'PinClassAdapter')
  const factory LegacyPin({
    @HiveField(0) required String value,
    @HiveField(1) required int attemptsLeft,
    @HiveField(2) required int lastFailure,
    @HiveField(3) required bool isLocked,
    @HiveField(4, defaultValue: 0) @Default(0) int lockouts,
  }) = _LegacyPin;
  const LegacyPin._();
}
