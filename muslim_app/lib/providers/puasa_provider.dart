import 'package:flutter/material.dart';
import '../core/db/database_helper.dart';

class PuasaProvider with ChangeNotifier {
  final db = DatabaseHelper.instance;

  bool puasa = false;
  bool tidakPuasa = false;
  String alasan = "";

  Future<void> loadToday() async {
    await db.ensurePuasaToday();

    final data = await db.getPuasaToday();

    if (data != null) {
      puasa = data['status'] == 1;
      tidakPuasa = data['status'] == 0;
      alasan = data['alasan'] ?? "";
    }

    notifyListeners();
  }

  Future<void> setPuasa(bool value) async {
    puasa = value;
    tidakPuasa = !value;

    await db.insertOrUpdatePuasa(
      db.today(),
      value ? 1 : 0,
      value ? null : alasan,
    );

    notifyListeners();
  }

  Future<void> setAlasan(String text) async {
    alasan = text;

    await db.insertOrUpdatePuasa(
      db.today(),
      0,
      alasan,
    );

    notifyListeners();
  }
}