import 'package:flutter/material.dart';
import '../core/db/database_helper.dart';

class CeramahProvider with ChangeNotifier {
  final db = DatabaseHelper.instance;

  List<Map<String, dynamic>> list = [];

  Future<void> load() async {
    list = await db.getAllCeramah();
    notifyListeners();
  }

  Future<void> tambah(String judul, String ustadz, String isi) async {
    final now = DateTime.now();
    final tanggal = "${now.year}-${now.month}-${now.day}";
    await db.insertCeramah(tanggal, judul, ustadz, isi);
    await load();
  }

  Future<void> edit(int id, String judul, String ustadz, String isi) async {
    await db.updateCeramah(id, judul, ustadz, isi);
    await load();
  }

  Future<void> hapus(int id) async {
    await db.deleteCeramah(id);
    await load();
  }
}
