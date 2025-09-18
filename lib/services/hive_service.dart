import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String settingsBoxName = 'settings';
  static const String cacheBoxName = 'cache';

  static Future<void> ensureInitialized() async {
    await Hive.initFlutter();
    await Future.wait([
      Hive.openBox(settingsBoxName),
      Hive.openBox(cacheBoxName),
    ]);
  }
}

