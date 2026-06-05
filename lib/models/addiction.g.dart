// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'addiction.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AddictionAdapter extends TypeAdapter<Addiction> {
  @override
  final int typeId = 0;

  @override
  Addiction read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Addiction(
      name: fields[0] as String,
      sobrietyStartDate: fields[1] as DateTime,
      history: (fields[2] as List?)?.cast<SobrietyRecord>(),
    );
  }

  @override
  void write(BinaryWriter writer, Addiction obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.sobrietyStartDate)
      ..writeByte(2)
      ..write(obj.history);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AddictionAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
