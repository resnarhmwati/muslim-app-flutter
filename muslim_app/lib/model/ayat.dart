class Ayat {
  final int nomorAyat;
  final String teksArab;
  final String teksLatin;
  final String arti;

  Ayat({
    required this.nomorAyat,
    required this.teksArab,
    required this.teksLatin,
    required this.arti,
  });

  factory Ayat.fromJson(Map<String, dynamic> json) {
    return Ayat(
      nomorAyat: json['nomorAyat'],
      teksArab: json['teksArab'],
      teksLatin: json['teksLatin'],
      arti: json['teksIndonesia'],
    );
  }
}