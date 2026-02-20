import 'package:flutter/material.dart';
import '../core/db/database_helper.dart';

class SholatProvider with ChangeNotifier {
  final db = DatabaseHelper.instance;

  Map<String, int> sholat = {
    "subuh": 0,
    "dzuhur": 0,
    "ashar": 0,
    "maghrib": 0,
    "isya": 0,
    "dhuha": 0,
    "tahajud": 0,
    "witir": 0,
  };

  int get totalDone =>
      sholat.values.where((e) => e == 1).length;

  int get totalSholat => sholat.length;

  Future<void> loadToday() async {
    await db.ensureSholatToday();
    final data = await db.getSholatToday();

    if (data != null) {
      sholat.forEach((k, v) {
        sholat[k] = data[k] ?? 0;
      });
    }

    notifyListeners();
  }

  Future<void> toggle(String key) async {
    sholat[key] = sholat[key] == 1 ? 0 : 1;
    await db.updateSholat(key, sholat[key]!);
    notifyListeners();
  }
}