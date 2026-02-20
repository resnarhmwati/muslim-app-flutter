import 'dart:convert';
import 'package:http/http.dart' as http;

import '../model/surah_detail.dart';
import '../model/surah.dart';
import '../model/ayat.dart';

class QuranService {

  /// 🔹 Ambil daftar semua surat
  Future<List<Surah>> fetchSurahList() async {
    final url = Uri.parse('https://equran.id/api/v2/surat');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final List list = jsonData['data'];

      return list.map((e) => Surah.fromJson(e)).toList();
    } else {
      throw Exception('Gagal mengambil daftar surat');
    }
  }

  /// 🔹 Ambil DETAIL satu surat (untuk SurahViewModel)
  Future<SurahDetail> fetchSurah(int nomor) async {
    final url = Uri.parse('https://equran.id/api/v2/surat/$nomor');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return SurahDetail.fromJson(jsonData['data']);
    } else {
      throw Exception('Gagal mengambil detail surat');
    }
  }

  /// 🔹 Ambil AYAT per ayat
  Future<List<Ayat>> fetchAyat(int nomor) async {
    final url = Uri.parse('https://equran.id/api/v2/surat/$nomor');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final List list = jsonData['data']['ayat'];

      return list.map((e) => Ayat.fromJson(e)).toList();
    } else {
      throw Exception('Gagal mengambil ayat');
    }
  }
}