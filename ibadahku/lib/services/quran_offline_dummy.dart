class QuranOfflineDummy {

  static Future<Map<String, dynamic>> getSurah(int nomor) async {
    // simulasi delay kayak baca file local
    await Future.delayed(const Duration(milliseconds: 300));

    return {
      "nomor": nomor,
      "nama": "Al-Fatihah (Offline)",
      "ayat": [
        {
          "nomorAyat": 1,
          "teksArab": "بِسْمِ اللّٰهِ الرَّحْمٰنِ الرَّحِيْمِ",
          "teksLatin": "Bismillāhir-raḥmānir-raḥīm",
          "arti": "Dengan nama Allah Yang Maha Pengasih, Maha Penyayang"
        },
        {
          "nomorAyat": 2,
          "teksArab": "الْحَمْدُ لِلّٰهِ رَبِّ الْعٰلَمِيْنَ",
          "teksLatin": "Al-ḥamdu lillāhi rabbil-‘ālamīn",
          "arti": "Segala puji bagi Allah, Tuhan seluruh alam"
        },
      ]
    };
  }
}
