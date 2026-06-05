import 'package:hive/hive.dart';

part 'sobriety_record.g.dart';

@HiveType(typeId: 3)
class SobrietyRecord extends HiveObject {

  @HiveField(0)
  DateTime startDate;

  @HiveField(1)
  DateTime endDate;

  @HiveField(2)
  int totalDays;

  SobrietyRecord({
    required this.startDate,
    required this.endDate,
    required this.totalDays,
  });
}