// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'legacy_pin.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PinClassAdapter extends TypeAdapter<_LegacyPin> {
  @override
  final typeId = 9;

  @override
  _LegacyPin read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return _LegacyPin(
      value: fields[0] as String,
      attemptsLeft: (fields[1] as num).toInt(),
      lastFailure: (fields[2] as num).toInt(),
      isLocked: fields[3] as bool,
      lockouts: fields[4] == null ? 0 : (fields[4] as num).toInt(),
    );
  }

  @override
  void write(BinaryWriter writer, _LegacyPin obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.value)
      ..writeByte(1)
      ..write(obj.attemptsLeft)
      ..writeByte(2)
      ..write(obj.lastFailure)
      ..writeByte(3)
      ..write(obj.isLocked)
      ..writeByte(4)
      ..write(obj.lockouts);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PinClassAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
