import 'package:flutter/material.dart';
import '../core/db/database_helper.dart';

class InfakProvider with ChangeNotifier {
  final db = DatabaseHelper.instance;

  List<Map<String, dynamic>> list = [];
  int total = 0;

  Future<void> load() async {
    list = await db.getAllInfak();
    total = await db.totalInfakBulanIni();
    notifyListeners();
  }

  Future<void> add(int jumlah, String ket) async {
    await db.insertInfak(jumlah, ket.isEmpty ? "Sedekah" : ket);
    await load();
  }

  Future<void> update(int id, int jumlah, String ket) async {
    final database = await db.database;
    await database.update(
      'infak',
      {
        'jumlah': jumlah,
        'keterangan': ket.isEmpty ? "Sedekah" : ket,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
    await load();
  }

  Future<void> delete(int id) async {
    final database = await db.database;
    await database.delete('infak', where: 'id = ?', whereArgs: [id]);
    await load();
  }
}