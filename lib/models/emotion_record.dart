import 'package:hive/hive.dart';

part 'emotion_record.g.dart';

@HiveType(typeId: 1)
class EmotionRecord extends HiveObject {

  @HiveField(0)
  DateTime date;

  @HiveField(1)
  String emotion;

  @HiveField(2)
  String note;

  EmotionRecord({
    required this.date,
    required this.emotion,
    required this.note,
  });
}