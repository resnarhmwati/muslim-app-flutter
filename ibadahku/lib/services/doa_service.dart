import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/doa_model.dart';

class DoaService {
  static Future<Doa?> getDoa() async {
    try {
      final response = await http.get(
        Uri.parse('https://open-api.my.id/api/doa'),
        headers: {
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        // kalau API return array
        if (data is List) {
          final random = data[0];
          return Doa.fromJson(random);
        }

        // kalau return object
        return Doa.fromJson(data);
      } else {
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Exception: $e");
    }

    return null;
  }
}