import 'package:flutter/material.dart';
import '../core/db/database_helper.dart';

class RamadhanReportProvider with ChangeNotifier {
  final db = DatabaseHelper.instance;

  List<Map<String, dynamic>> list = [];

  int totalPuasa = 0;
  int totalWajib = 0;
  int totalSunnah = 0;
  int totalInfak = 0;

  Future<void> load() async {
    list = await db.getRamadhanReport();

    totalPuasa = 0;
    totalWajib = 0;
    totalSunnah = 0;
    totalInfak = 0;

    for (final d in list) {
      if (d['puasa'] == 1) totalPuasa++;
      totalWajib += (d['wajib'] ?? 0) as int;
      totalSunnah += (d['sunnah'] ?? 0) as int;
      totalInfak += (d['infak'] ?? 0) as int;
    }

    notifyListeners();
  }
}