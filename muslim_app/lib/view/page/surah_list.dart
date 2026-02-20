import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/surah_list_viewmodel.dart';
import '../widget/header.dart';
import 'surah_detail.dart';

/// 🔢 Convert number to Arabic
String arabNumber(int number) {
  const arab = ['٠','١','٢','٣','٤','٥','٦','٧','٨','٩'];
  return number
      .toString()
      .split('')
      .map((e) => arab[int.parse(e)])
      .join();
}

class SurahListPage extends StatefulWidget {
  const SurahListPage({super.key});

  @override
  State<SurahListPage> createState() => _SurahListPageState();
}

class _SurahListPageState extends State<SurahListPage> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SurahListViewModel()..loadSurah(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F4FB),

        // ❌ AppBar dihapus → diganti HeaderWidget
        body: Column(
          children: [

            /// 🌙 HEADER + SEARCH
            Column(
              children: [
                const HeaderWidget(title: "Al-Qur'an"),

                // 🔍 SEARCH BAR (tetap putih)
                Container(
                  margin: const EdgeInsets.fromLTRB(16, 12, 16, 10),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: TextField(
                    onChanged: (v) {
                      setState(() {
                        query = v.toLowerCase();
                      });
                    },
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Cari surat...',
                      icon: Icon(Icons.search, color: Color(0xFF7B2CBF)),
                    ),
                  ),
                ),
              ],
            ),

            /// 📜 LIST SURAH
            Expanded(
              child: Consumer<SurahListViewModel>(
                builder: (context, vm, _) {
                  if (vm.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final filtered = vm.surahList.where((s) {
                    return s.namaLatin.toLowerCase().contains(query) ||
                           s.nama.contains(query);
                  }).toList();

                  return ListView.builder(
                    padding: const EdgeInsets.only(bottom: 20),
                    itemCount: filtered.length,
                    itemBuilder: (context, i) {
                      final s = filtered[i];

                      return Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => SurahDetailPage(
                                  nomorSurah: s.nomor,
                                  namaSurah: s.namaLatin,
                                ),
                              ),
                            );
                          },
                          child: Row(
                            children: [

                              // 🔵 NUMBER BADGE
                              Container(
                                width: 44,
                                height: 44,
                                alignment: Alignment.center,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xFF7B2CBF),
                                      Color(0xFF9D4EDD),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                child: Text(
                                  arabNumber(s.nomor),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 14),

                              // 📖 INFO
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      s.namaLatin,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF2D2D2D),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${s.tempatTurun} • ${s.jumlahAyat} ayat',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // 🕌 ARABIC NAME
                              Text(
                                s.nama,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF5A189A),
                                  fontFamily: 'Amiri',
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}