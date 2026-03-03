import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/surah_viewmodel.dart';

class SurahDetailPage extends StatefulWidget {
  final int nomorSurah;
  final String namaSurah;

  const SurahDetailPage({
    super.key,
    required this.nomorSurah,
    required this.namaSurah,
  });

  @override
  State<SurahDetailPage> createState() => _SurahDetailPageState();
}

class _SurahDetailPageState extends State<SurahDetailPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<SurahViewModel>().loadSurah(widget.nomorSurah);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.namaSurah),
        centerTitle: true,
      ),
      body: Consumer<SurahViewModel>(
        builder: (context, vm, _) {
          if (vm.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (vm.error.isNotEmpty) {
            return Center(child: Text(vm.error));
          }

          if (vm.surah == null) {
            return const Center(child: Text('Data tidak tersedia'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: vm.surah!.ayat.length,
            itemBuilder: (context, index) {
              final ayat = vm.surah!.ayat[index];

              return Padding(
                padding: const EdgeInsets.only(bottom: 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ================= BARIS ARAB + NOMOR =================
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // NOMOR AYAT
                        Container(
                          width: 34,
                          height: 34,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 150, 93, 204),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            arabNumber(ayat.nomorAyat),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        // TEKS ARAB
                        Expanded(
                          child: Text(
                            ayat.teksArab,
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontFamily: 'ArabQuran',
                              fontSize: 28,
                              height: 2,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // ================= LATIN =================
                    Text(
                      ayat.teksLatin,
                      style: TextStyle(
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                        color: Colors.grey.shade700,
                      ),
                    ),

                    const SizedBox(height: 6),

                    // ================= ARTI =================
                    Text(
                      ayat.arti,
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  // ================= ANGKA ARAB =================
  String arabNumber(int number) {
    const arab = ['٠','١','٢','٣','٤','٥','٦','٧','٨','٩'];
    return number
        .toString()
        .split('')
        .map((e) => arab[int.parse(e)])
        .join();
  }
}