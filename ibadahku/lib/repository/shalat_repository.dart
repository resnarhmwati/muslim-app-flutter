import 'dart:convert';
import 'package:http/http.dart' as http;

import '../model/shalat_schedule_response.dart';

class ShalatRepository {
  // API base
  static const String _baseUrl = 'https://api.myquran.com/v2';

  /// Ambil jadwal shalat 1 bulan penuh
  /// cityId = id kota (contoh: 1206 = Jakarta)
  /// year = tahun (contoh: 2025)
  /// month = bulan (1-12)
  Future<ShalatScheduleResponse> getMonthlySchedule({
    required int cityId,
    required int year,
    required int month,
  }) async {
    final url =
        '$_baseUrl/sholat/jadwal/$cityId/$year/${month.toString().padLeft(2, '0')}';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final jsonBody = json.decode(response.body);
      return ShalatScheduleResponse.fromJson(jsonBody);
    } else {
      throw Exception('Gagal mengambil data jadwal shalat');
    }
  }
}