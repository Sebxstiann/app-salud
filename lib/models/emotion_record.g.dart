// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'emotion_record.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class EmotionRecordAdapter extends TypeAdapter<EmotionRecord> {
  @override
  final int typeId = 1;

  @override
  EmotionRecord read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return EmotionRecord(
      date: fields[0] as DateTime,
      emotion: fields[1] as String,
      note: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, EmotionRecord obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.date)
      ..writeByte(1)
      ..write(obj.emotion)
      ..writeByte(2)
      ..write(obj.note);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EmotionRecordAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
