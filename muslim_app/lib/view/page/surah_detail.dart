import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/surah_detail_viewmodel.dart';
import '../widget/header.dart';

class SurahDetailPage extends StatelessWidget {
  final int nomorSurah;
  final String namaSurah;

  const SurahDetailPage({
    super.key,
    required this.nomorSurah,
    required this.namaSurah,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SurahViewModel()..loadSurah(nomorSurah),
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F4FB),

        // ❌ AppBar dihapus → pakai HeaderWidget
        body: Column(
          children: [

            /// 🌙 HEADER
            HeaderWidget(title: namaSurah),

            /// 📖 CONTENT
            Expanded(
              child: Consumer<SurahViewModel>(
                builder: (context, vm, _) {
                  if (vm.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (vm.error.isNotEmpty) {
                    return Center(child: Text(vm.error));
                  }

                  final surah = vm.surah;
                  if (surah == null) {
                    return const Center(child: Text('Data kosong'));
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: surah.ayat.length,
                    itemBuilder: (context, index) {
                      final ayat = surah.ayat[index];

                      return Container(
                        margin: const EdgeInsets.only(bottom: 20),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            /// 🔢 NOMOR AYAT
                            Container(
                              width: 42,
                              height: 42,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                                border: Border.all(
                                  color: const Color.fromARGB(255, 185, 84, 206),
                                  width: 2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.08),
                                    blurRadius: 6,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Text(
                                arabNumber(ayat.nomorAyat),
                                style: const TextStyle(
                                  color: Color.fromARGB(255, 185, 84, 206),
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            const SizedBox(height: 12),

                            /// 🕌 ARAB
                            Align(
                              alignment: Alignment.centerRight,
                              child: Directionality(
                                textDirection: TextDirection.rtl,
                                child: Text(
                                  ayat.teksArab.trim(),
                                  textAlign: TextAlign.right,
                                  style: const TextStyle(
                                    fontFamily: 'ArabQuran',
                                    fontSize: 28,
                                    height: 2,
                                  ),
                                  softWrap: true,
                                ),
                              ),
                            ),

                            const SizedBox(height: 12),

                            /// 🔤 LATIN
                            Text(
                              ayat.teksLatin,
                              style: const TextStyle(
                                fontStyle: FontStyle.italic,
                                color: Colors.grey,
                              ),
                            ),

                            const SizedBox(height: 6),

                            /// 🇮🇩 ARTI
                            Text(ayat.arti),
                          ],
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

  String arabNumber(int number) {
    const arab = ['٠','١','٢','٣','٤','٥','٦','٧','٨','٩'];
    return number
        .toString()
        .split('')
        .map((e) => arab[int.parse(e)])
        .join();
  }
}