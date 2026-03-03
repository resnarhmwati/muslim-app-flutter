import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/doa_model.dart';

class DoaRemoteDataSource {
  Future<List<Doa>> fetchDoa() async {
    final res = await http.get(
      Uri.parse('https://open-api.my.id/api/doa'),
      headers: {'Accept': 'application/json'},
    );

    if (res.statusCode == 200) {
      final List data = json.decode(res.body);
      return data.map((e) => Doa.fromJson(e)).toList();
    } else {
      throw Exception("API Error ${res.statusCode}");
    }
  }
}