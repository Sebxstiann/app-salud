import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../models/emotion_record.dart';

class EmotionProvider extends ChangeNotifier {
  List<EmotionRecord> emotions = [];

  Future<void> loadEmotions() async {
    final box = Hive.box<EmotionRecord>('emotionBox');

    emotions = box.values.toList();

    notifyListeners();
  }

  Future<void> addEmotion(
    EmotionRecord emotion,
  ) async {
    final box = Hive.box<EmotionRecord>('emotionBox');

    await box.add(emotion);

    emotions.add(emotion);

    notifyListeners();
  }

  bool hasEmotionToday() {
    final now = DateTime.now();

    return emotions.any((emotion) {
      return emotion.date.year == now.year &&
          emotion.date.month == now.month &&
          emotion.date.day == now.day;
    });
  }

  EmotionRecord? getEmotionForDay(
    DateTime date,
  ) {
    try {
      return emotions.firstWhere(
        (emotion) =>
            emotion.date.year == date.year &&
            emotion.date.month == date.month &&
            emotion.date.day == date.day,
      );
    } catch (_) {
      return null;
    }
  }
}