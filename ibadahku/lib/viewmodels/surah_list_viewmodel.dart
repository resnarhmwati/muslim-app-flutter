import 'package:flutter/material.dart';
import 'package:ibadahku/model/ayat.dart';
import 'package:ibadahku/model/surah.dart';
import 'package:ibadahku/services/quran_service.dart';

class SurahListViewModel extends ChangeNotifier {
  final QuranService _service = QuranService();

  List<Surah> surahList = [];
  bool isLoading = false;

  Future<void> loadSurah() async {
    isLoading = true;
    notifyListeners();

    surahList = await _service.fetchSurahList();

    isLoading = false;
    notifyListeners();
  }
}
