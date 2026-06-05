import 'package:hive/hive.dart';

import 'addiction.dart';

part 'user_profile.g.dart';

@HiveType(typeId: 2)
class UserProfile extends HiveObject {

  @HiveField(0)
  String fullName;

  @HiveField(1)
  DateTime birthDate;

  @HiveField(2)
  int age;

  @HiveField(3)
  double weight;

  @HiveField(4)
  double height;

  @HiveField(5)
  List<Addiction> addictions;

  @HiveField(6)
  List<String> diseases;

  UserProfile({
    required this.fullName,
    required this.birthDate,
    required this.age,
    required this.weight,
    required this.height,
    required this.addictions,
    required this.diseases,
  });
}