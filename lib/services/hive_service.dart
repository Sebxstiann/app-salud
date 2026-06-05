import 'package:hive_flutter/hive_flutter.dart';

import '../models/addiction.dart';
import '../models/user_profile.dart';
import '../models/emotion_record.dart';
import '../models/sobriety_record.dart';

class HiveService {

  static Future<void> init() async {

    await Hive.initFlutter();

    // Adapters
    Hive.registerAdapter(
      AddictionAdapter(),
    );

    Hive.registerAdapter(
      SobrietyRecordAdapter(),
    );

    Hive.registerAdapter(
      UserProfileAdapter(),
    );

    Hive.registerAdapter(
      EmotionRecordAdapter(),
    );

    // Boxes
    await Hive.openBox<UserProfile>(
      'userBox',
    );

    await Hive.openBox<EmotionRecord>(
      'emotionBox',
    );
  }
}