import 'package:flutter/material.dart';
import 'package:muslim_app/view/widget/header.dart';

class AsmaulHusnaPage extends StatelessWidget {
  const AsmaulHusnaPage({super.key});

  static const List<Map<String, String>> asmaulHusna = [
    {"arab": "ٱلرَّحْمَـٰنُ", "latin": "Ar-Rahman", "arti": "Yang Maha Pengasih"},
    {"arab": "ٱلرَّحِيمُ", "latin": "Ar-Rahim", "arti": "Yang Maha Penyayang"},
    {"arab": "ٱلْمَلِكُ", "latin": "Al-Malik", "arti": "Yang Maha Merajai"},
    {"arab": "ٱلْقُدُّوسُ", "latin": "Al-Quddus", "arti": "Yang Maha Suci"},
    {"arab": "ٱلسَّلَامُ", "latin": "As-Salam", "arti": "Yang Maha Memberi Kesejahteraan"},
    {"arab": "ٱلْمُؤْمِنُ", "latin": "Al-Mu’min", "arti": "Yang Maha Memberi Keamanan"},
    {"arab": "ٱلْمُهَيْمِنُ", "latin": "Al-Muhaimin", "arti": "Yang Maha Memelihara"},
    {"arab": "ٱلْعَزِيزُ", "latin": "Al-‘Aziz", "arti": "Yang Maha Perkasa"},
    {"arab": "ٱلْجَبَّارُ", "latin": "Al-Jabbar", "arti": "Yang Maha Kuasa"},
    {"arab": "ٱلْمُتَكَبِّرُ", "latin": "Al-Mutakabbir", "arti": "Yang Maha Agung"},
    {"arab": "ٱلْخَالِقُ", "latin": "Al-Khaliq", "arti": "Yang Maha Pencipta"},
    {"arab": "ٱلْبَارِئُ", "latin": "Al-Bari", "arti": "Yang Maha Melepaskan"},
    {"arab": "ٱلْمُصَوِّرُ", "latin": "Al-Musawwir", "arti": "Yang Maha Membentuk Rupa"},
    {"arab": "ٱلْغَفَّارُ", "latin": "Al-Ghaffar", "arti": "Yang Maha Pengampun"},
    {"arab": "ٱلْقَهَّارُ", "latin": "Al-Qahhar", "arti": "Yang Maha Menundukkan"},
    {"arab": "ٱلْوَهَّابُ", "latin": "Al-Wahhab", "arti": "Yang Maha Pemberi Karunia"},
    {"arab": "ٱلْرَّزَّاقُ", "latin": "Ar-Razzaq", "arti": "Yang Maha Pemberi Rezeki"},
    {"arab": "ٱلْفَتَّاحُ", "latin": "Al-Fattah", "arti": "Yang Maha Pembuka Rahmat"},
    {"arab": "ٱلْعَلِيمُ", "latin": "Al-‘Alim", "arti": "Yang Maha Mengetahui"},
    {"arab": "ٱلْقَابِضُ", "latin": "Al-Qabid", "arti": "Yang Maha Menyempitkan"},
    {"arab": "ٱلْبَاسِطُ", "latin": "Al-Basit", "arti": "Yang Maha Melapangkan"},
    {"arab": "ٱلْخَافِضُ", "latin": "Al-Khafid", "arti": "Yang Maha Merendahkan"},
    {"arab": "ٱلْرَّافِعُ", "latin": "Ar-Rafi", "arti": "Yang Maha Meninggikan"},
    {"arab": "ٱلْمُعِزُّ", "latin": "Al-Mu’izz", "arti": "Yang Maha Memuliakan"},
    {"arab": "ٱلْمُذِلُّ", "latin": "Al-Muzill", "arti": "Yang Maha Menghinakan"},
    {"arab": "ٱلسَّمِيعُ", "latin": "As-Sami", "arti": "Yang Maha Mendengar"},
    {"arab": "ٱلْبَصِيرُ", "latin": "Al-Basir", "arti": "Yang Maha Melihat"},
    {"arab": "ٱلْحَكَمُ", "latin": "Al-Hakam", "arti": "Yang Maha Menetapkan"},
    {"arab": "ٱلْعَدْلُ", "latin": "Al-‘Adl", "arti": "Yang Maha Adil"},
    {"arab": "ٱللَّطِيفُ", "latin": "Al-Latif", "arti": "Yang Maha Lembut"},
    {"arab": "ٱلْخَبِيرُ", "latin": "Al-Khabir", "arti": "Yang Maha Mengetahui Rahasia"},
    {"arab": "ٱلْحَلِيمُ", "latin": "Al-Halim", "arti": "Yang Maha Penyantun"},
    {"arab": "ٱلْعَظِيمُ", "latin": "Al-‘Azim", "arti": "Yang Maha Agung"},
    {"arab": "ٱلْغَفُورُ", "latin": "Al-Ghafur", "arti": "Yang Maha Pengampun"},
    {"arab": "ٱلشَّكُورُ", "latin": "Asy-Syakur", "arti": "Yang Maha Pembalas Budi"},
    {"arab": "ٱلْعَلِيُّ", "latin": "Al-‘Ali", "arti": "Yang Maha Tinggi"},
    {"arab": "ٱلْكَبِيرُ", "latin": "Al-Kabir", "arti": "Yang Maha Besar"},
    {"arab": "ٱلْحَفِيظُ", "latin": "Al-Hafiz", "arti": "Yang Maha Memelihara"},
    {"arab": "ٱلْمُقِيتُ", "latin": "Al-Muqit", "arti": "Yang Maha Pemberi Kecukupan"},
    {"arab": "ٱلْحَسِيبُ", "latin": "Al-Hasib", "arti": "Yang Maha Membuat Perhitungan"},
    {"arab": "ٱلْجَلِيلُ", "latin": "Al-Jalil", "arti": "Yang Maha Luhur"},
    {"arab": "ٱلْكَرِيمُ", "latin": "Al-Karim", "arti": "Yang Maha Mulia"},
    {"arab": "ٱلْرَّقِيبُ", "latin": "Ar-Raqib", "arti": "Yang Maha Mengawasi"},
    {"arab": "ٱلْمُجِيبُ", "latin": "Al-Mujib", "arti": "Yang Maha Mengabulkan"},
    {"arab": "ٱلْوَاسِعُ", "latin": "Al-Wasi", "arti": "Yang Maha Luas"},
    {"arab": "ٱلْحَكِيمُ", "latin": "Al-Hakim", "arti": "Yang Maha Bijaksana"},
    {"arab": "ٱلْوَدُودُ", "latin": "Al-Wadud", "arti": "Yang Maha Mengasihi"},
    {"arab": "ٱلْمَجِيدُ", "latin": "Al-Majid", "arti": "Yang Maha Mulia"},
    {"arab": "ٱلْبَاعِثُ", "latin": "Al-Ba’its", "arti": "Yang Maha Membangkitkan"},
    {"arab": "ٱلشَّهِيدُ", "latin": "Asy-Syahid", "arti": "Yang Maha Menyaksikan"},
    {"arab": "ٱلْحَقُّ", "latin": "Al-Haqq", "arti": "Yang Maha Benar"},
    {"arab": "ٱلْوَكِيلُ", "latin": "Al-Wakil", "arti": "Yang Maha Memelihara"},
    {"arab": "ٱلْقَوِيُّ", "latin": "Al-Qawiyy", "arti": "Yang Maha Kuat"},
    {"arab": "ٱلْمَتِينُ", "latin": "Al-Matin", "arti": "Yang Maha Kokoh"},
    {"arab": "ٱلْوَلِيُّ", "latin": "Al-Waliyy", "arti": "Yang Maha Melindungi"},
    {"arab": "ٱلْحَمِيدُ", "latin": "Al-Hamid", "arti": "Yang Maha Terpuji"},
    {"arab": "ٱلْمُحْصِي", "latin": "Al-Muhsi", "arti": "Yang Maha Menghitung"},
    {"arab": "ٱلْمُبْدِئُ", "latin": "Al-Mubdi", "arti": "Yang Maha Memulai"},
    {"arab": "ٱلْمُعِيدُ", "latin": "Al-Mu’id", "arti": "Yang Maha Mengembalikan"},
    {"arab": "ٱلْمُحْيِي", "latin": "Al-Muhyi", "arti": "Yang Maha Menghidupkan"},
    {"arab": "ٱلْمُمِيتُ", "latin": "Al-Mumit", "arti": "Yang Maha Mematikan"},
    {"arab": "ٱلْحَيُّ", "latin": "Al-Hayy", "arti": "Yang Maha Hidup"},
    {"arab": "ٱلْقَيُّومُ", "latin": "Al-Qayyum", "arti": "Yang Maha Berdiri Sendiri"},
    {"arab": "ٱلْوَاجِدُ", "latin": "Al-Wajid", "arti": "Yang Maha Menemukan"},
    {"arab": "ٱلْمَاجِدُ", "latin": "Al-Majid", "arti": "Yang Maha Mulia"},
    {"arab": "ٱلْوَاحِدُ", "latin": "Al-Wahid", "arti": "Yang Maha Esa"},
    {"arab": "ٱلْأَحَدُ", "latin": "Al-Ahad", "arti": "Yang Maha Tunggal"},
    {"arab": "ٱلصَّمَدُ", "latin": "As-Samad", "arti": "Yang Maha Dibutuhkan"},
    {"arab": "ٱلْقَادِرُ", "latin": "Al-Qadir", "arti": "Yang Maha Kuasa"},
    {"arab": "ٱلْمُقْتَدِرُ", "latin": "Al-Muqtadir", "arti": "Yang Maha Menentukan"},
    {"arab": "ٱلْمُقَدِّمُ", "latin": "Al-Muqaddim", "arti": "Yang Maha Mendahulukan"},
    {"arab": "ٱلْمُؤَخِّرُ", "latin": "Al-Mu’akhkhir", "arti": "Yang Maha Mengakhirkan"},
    {"arab": "ٱلْأَوَّلُ", "latin": "Al-Awwal", "arti": "Yang Maha Awal"},
    {"arab": "ٱلْآخِرُ", "latin": "Al-Akhir", "arti": "Yang Maha Akhir"},
    {"arab": "ٱلظَّاهِرُ", "latin": "Az-Zahir", "arti": "Yang Maha Nyata"},
    {"arab": "ٱلْبَاطِنُ", "latin": "Al-Batin", "arti": "Yang Maha Ghaib"},
    {"arab": "ٱلْوَالِي", "latin": "Al-Wali", "arti": "Yang Maha Memerintah"},
    {"arab": "ٱلْمُتَعَالِي", "latin": "Al-Muta’ali", "arti": "Yang Maha Tinggi"},
    {"arab": "ٱلْبَرُّ", "latin": "Al-Barr", "arti": "Yang Maha Penderma"},
    {"arab": "ٱلتَّوَّابُ", "latin": "At-Tawwab", "arti": "Yang Maha Penerima Taubat"},
    {"arab": "ٱلْمُنْتَقِمُ", "latin": "Al-Muntaqim", "arti": "Yang Maha Pemberi Balasan"},
    {"arab": "ٱلْعَفُوُّ", "latin": "Al-‘Afuww", "arti": "Yang Maha Pemaaf"},
    {"arab": "ٱلرَّؤُوفُ", "latin": "Ar-Ra’uf", "arti": "Yang Maha Pengasih"},
    {"arab": "مَالِكُ ٱلْمُلْكِ", "latin": "Malikul Mulk", "arti": "Yang Maha Penguasa Kerajaan"},
    {"arab": "ذُو ٱلْجَلَالِ وَٱلْإِكْرَامِ", "latin": "Dzul Jalali Wal Ikram", "arti": "Yang Maha Pemilik Kebesaran"},
    {"arab": "ٱلْمُقْسِطُ", "latin": "Al-Muqsit", "arti": "Yang Maha Adil"},
    {"arab": "ٱلْجَامِعُ", "latin": "Al-Jami", "arti": "Yang Maha Mengumpulkan"},
    {"arab": "ٱلْغَنِيُّ", "latin": "Al-Ghani", "arti": "Yang Maha Kaya"},
    {"arab": "ٱلْمُغْنِي", "latin": "Al-Mughni", "arti": "Yang Maha Memberi Kekayaan"},
    {"arab": "ٱلْمَانِعُ", "latin": "Al-Mani", "arti": "Yang Maha Mencegah"},
    {"arab": "ٱلضَّارُّ", "latin": "Ad-Darr", "arti": "Yang Maha Memberi Mudharat"},
    {"arab": "ٱلنَّافِعُ", "latin": "An-Nafi", "arti": "Yang Maha Memberi Manfaat"},
    {"arab": "ٱلنُّورُ", "latin": "An-Nur", "arti": "Yang Maha Bercahaya"},
    {"arab": "ٱلْهَادِي", "latin": "Al-Hadi", "arti": "Yang Maha Pemberi Petunjuk"},
    {"arab": "ٱلْبَدِيعُ", "latin": "Al-Badi", "arti": "Yang Maha Pencipta Tanpa Contoh"},
    {"arab": "ٱلْبَاقِي", "latin": "Al-Baqi", "arti": "Yang Maha Kekal"},
    {"arab": "ٱلْوَارِثُ", "latin": "Al-Waris", "arti": "Yang Maha Pewaris"},
    {"arab": "ٱلرَّشِيدُ", "latin": "Ar-Rasyid", "arti": "Yang Maha Pandai"},
    {"arab": "ٱلصَّبُورُ", "latin": "As-Sabur", "arti": "Yang Maha Sabar"}
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F0FF),

      body: Column(
        children: [
          /// 🔹 HEADER CUSTOM
          const HeaderWidget(title: "Asmaul Husna"),

          /// 🔹 LIST DATA
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: asmaulHusna.length,
              itemBuilder: (context, index) {
                final item = asmaulHusna[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      /// 🔹 NOMOR
                      CircleAvatar(
                        backgroundColor:
                            Colors.deepPurple.withOpacity(0.1),
                        child: Text(
                          "${index + 1}",
                          style: const TextStyle(
                            color: Colors.deepPurple,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(width: 16),

                      /// 🔹 TEXT
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              item["arab"]!,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2E1065),
                              ),
                            ),
                            Text(
                              item["latin"]!,
                              style: const TextStyle(
                                fontSize: 15,
                                color: Colors.deepPurple,
                              ),
                            ),
                            Text(
                              item["arti"]!,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}