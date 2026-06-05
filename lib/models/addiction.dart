import 'package:hive/hive.dart';

import 'sobriety_record.dart';

part 'addiction.g.dart';

@HiveType(typeId: 0)
class Addiction extends HiveObject {

  @HiveField(0)
  String name;

  @HiveField(1)
  DateTime sobrietyStartDate;

  @HiveField(2)
  List<SobrietyRecord> history;

  Addiction({
    required this.name,
    required this.sobrietyStartDate,
    List<SobrietyRecord>? history,
  }) : history = history ?? [];
}