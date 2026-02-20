import 'package:flutter/material.dart';
import 'package:muslim_app/model/ayat.dart';
import 'package:muslim_app/model/surah.dart';
import 'package:muslim_app/services/quran_service.dart';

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
