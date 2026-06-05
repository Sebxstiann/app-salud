import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../models/user_profile.dart';
import '../models/addiction.dart';
import '../models/sobriety_record.dart';

class UserProvider extends ChangeNotifier {

  UserProfile? _profile;

  UserProfile? get profile => _profile;

  bool get hasProfile => _profile != null;

  Future<void> loadUser() async {

    final box =
        Hive.box<UserProfile>(
      'userBox',
    );

    if (box.isNotEmpty) {
      _profile = box.getAt(0);
    }

    notifyListeners();
  }

  Future<void> saveProfile(
    UserProfile profile,
  ) async {

    final box =
        Hive.box<UserProfile>(
      'userBox',
    );

    await box.clear();

    await box.add(profile);

    _profile = profile;

    notifyListeners();
  }

  Future<void> updateProfile(
    UserProfile profile,
  ) async {

    final box =
        Hive.box<UserProfile>(
      'userBox',
    );

    await box.clear();

    await box.add(profile);

    _profile = profile;

    notifyListeners();
  }

  Future<void> resetSobriety(
    String addictionName,
  ) async {

    if (_profile == null) return;

    final addiction =
        _profile!.addictions.firstWhere(
      (item) =>
          item.name ==
          addictionName,
    );

    final now = DateTime.now();

    final totalDays =
        now
            .difference(
              addiction.sobrietyStartDate,
            )
            .inDays;

    addiction.history.add(
      SobrietyRecord(
        startDate:
            addiction.sobrietyStartDate,
        endDate: now,
        totalDays: totalDays,
      ),
    );

    addiction.sobrietyStartDate =
        now;

    await updateProfile(
      _profile!,
    );
  }

  Addiction? getAddiction(
    String addictionName,
  ) {

    if (_profile == null) {
      return null;
    }

    try {

      return _profile!.addictions
          .firstWhere(
        (item) =>
            item.name ==
            addictionName,
      );

    } catch (_) {

      return null;
    }
  }

  int getBestRecord(
    Addiction addiction,
  ) {

    final currentDays =
        DateTime.now()
            .difference(
              addiction.sobrietyStartDate,
            )
            .inDays;

    if (addiction.history.isEmpty) {
      return currentDays;
    }

    final bestHistory =
        addiction.history
            .map(
              (e) => e.totalDays,
            )
            .reduce(
              (a, b) =>
                  a > b ? a : b,
            );

    return currentDays >
            bestHistory
        ? currentDays
        : bestHistory;
  }

  int getRelapseCount(
    Addiction addiction,
  ) {

    return addiction.history.length;
  }
}