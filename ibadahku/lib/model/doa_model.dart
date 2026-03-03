class Doa {
  final int id;
  final String doa;
  final String ayat;
  final String latin;
  final String artinya;

  Doa({
    required this.id,
    required this.doa,
    required this.ayat,
    required this.latin,
    required this.artinya,
  });

  factory Doa.fromJson(Map<String, dynamic> json) {
    return Doa(
      id: json['id'] ?? 0,
      doa: (json['judul'] ?? '').toString(),
      ayat: (json['arab'] ?? '').toString(),
      latin: (json['latin'] ?? '').toString(),

      // 🔥 FIX UTAMA
      artinya: (json['terjemah'] ??
              json['arti'] ??
              'Terjemahan tidak tersedia')
          .toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'judul': doa,
        'arab': ayat,
        'latin': latin,
        'terjemah': artinya,
      };
}