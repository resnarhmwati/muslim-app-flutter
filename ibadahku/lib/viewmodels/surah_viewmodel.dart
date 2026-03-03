import 'package:flutter/material.dart';
import 'package:ibadahku/model/surah_detail.dart';
import 'package:ibadahku/services/quran_service.dart';

class SurahViewModel extends ChangeNotifier {
  final QuranService _service = QuranService();

  SurahDetail? surah;
  bool isLoading = false;
  String error = '';

  Future<void> loadSurah(int nomor) async {
    isLoading = true;
    error = '';
    notifyListeners();

    try {
      surah = await _service.fetchSurah(nomor);
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }
}