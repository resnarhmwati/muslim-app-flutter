import 'package:flutter/material.dart';
import '../model/surah_detail.dart';
import '../services/quran_service.dart';

class SurahViewModel extends ChangeNotifier {
  final QuranService _service = QuranService();

  SurahDetail? surah;
  bool isLoading = false;
  String error = '';

  Future<void> loadSurah(int nomor) async {
    try {
      isLoading = true;
      error = '';
      notifyListeners();

      surah = await _service.fetchSurah(nomor);
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}

bool offlineDummyMode = true; // 🔥 toggle disini
