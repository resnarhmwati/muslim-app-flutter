import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/doa_model.dart';

class DoaRepository {
  final String baseUrl = 'https://doa-doa-api-reborn.vercel.app/api';

  Future<List<Doa>> fetchDoaList() async {
    try {
      final res = await http.get(Uri.parse(baseUrl));

      if (res.statusCode == 200) {
        // API Reborn langsung mengirim List [ ], tidak perlu akses key 'data'
        final List jsonData = json.decode(res.body);
        return jsonData.map((e) => Doa.fromJson(e)).toList();
      } else {
        throw Exception('Gagal load data: ${res.statusCode}');
      }
    } catch (e) {
      // Menangkap ClientException (masalah koneksi)
      throw Exception('Masalah koneksi: $e');
    }
  }
}