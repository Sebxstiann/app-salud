// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sobriety_record.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SobrietyRecordAdapter extends TypeAdapter<SobrietyRecord> {
  @override
  final int typeId = 3;

  @override
  SobrietyRecord read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SobrietyRecord(
      startDate: fields[0] as DateTime,
      endDate: fields[1] as DateTime,
      totalDays: fields[2] as int,
    );
  }

  @override
  void write(BinaryWriter writer, SobrietyRecord obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.startDate)
      ..writeByte(1)
      ..write(obj.endDate)
      ..writeByte(2)
      ..write(obj.totalDays);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SobrietyRecordAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
