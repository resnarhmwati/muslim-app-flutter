class ShalatScheduleResponse {
  final List<ShalatDaySchedule> schedules;

  ShalatScheduleResponse({
    required this.schedules,
  });

  factory ShalatScheduleResponse.fromJson(Map<String, dynamic> json) {
    final List list = json['data']['jadwal'];
    return ShalatScheduleResponse(
      schedules: list.map((e) => ShalatDaySchedule.fromJson(e)).toList(),
    );
  }
}

class ShalatDaySchedule {
  final String tanggal;
  final String imsak;
  final String subuh;
  final String terbit;
  final String dhuha;
  final String dzuhur;
  final String ashar;
  final String maghrib;
  final String isya;

  ShalatDaySchedule({
    required this.tanggal,
    required this.imsak,
    required this.subuh,
    required this.terbit,
    required this.dhuha,
    required this.dzuhur,
    required this.ashar,
    required this.maghrib,
    required this.isya,
  });

  factory ShalatDaySchedule.fromJson(Map<String, dynamic> json) {
    return ShalatDaySchedule(
      tanggal: json['tanggal'] ?? '',
      imsak: json['imsak'] ?? '',
      subuh: json['subuh'] ?? '',
      terbit: json['terbit'] ?? '',
      dhuha: json['dhuha'] ?? '',
      dzuhur: json['dzuhur'] ?? '',
      ashar: json['ashar'] ?? '',
      maghrib: json['maghrib'] ?? '',
      isya: json['isya'] ?? '',
    );
  }
}