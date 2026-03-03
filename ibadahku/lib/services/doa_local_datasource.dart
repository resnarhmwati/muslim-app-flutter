import 'package:hive/hive.dart';
import '../model/doa_model.dart';

class DoaLocalDataSource {
  final box = Hive.box('doaBox');

  Future<void> cacheDoa(List<Doa> list) async {
    final jsonList = list.map((e) => e.toJson()).toList();
    await box.put('doa', jsonList);
  }

  List<Doa> getCachedDoa() {
    final data = box.get('doa');
    if (data == null) return [];

    return (data as List)
        .map((e) => Doa.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}