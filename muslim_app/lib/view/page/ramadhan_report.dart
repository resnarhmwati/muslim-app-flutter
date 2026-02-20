import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/../providers/ramadhan_report_provider.dart';
import '/../core/db/database_helper.dart';
import '../widget/header.dart';

const primaryPurple = Color(0xFF7E57C2);
const softPurple = Color(0xFFF3E5F5);

class RamadhanReportPage extends StatefulWidget {
  const RamadhanReportPage({super.key});

  @override
  State<RamadhanReportPage> createState() => _RamadhanReportPageState();
}

class _RamadhanReportPageState extends State<RamadhanReportPage> {
  final db = DatabaseHelper.instance;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<RamadhanReportProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<RamadhanReportProvider>();
    final today = DateTime.now();

    return Scaffold(
      backgroundColor: softPurple,
      body: Column(
        children: [

          const HeaderWidget(title: "Laporan Ramadhan"),

          if (prov.list.isEmpty)
            const Expanded(
              child: Center(child: Text("Belum ada data")),
            )
          else
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [

                  /// ================= STATISTIK =================
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: _gradientBox(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        const Text(
                          "Statistik Ramadhan",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(height: 16),

                        _stat("Puasa", "${prov.totalPuasa}/30", Icons.nightlight_round),
                        _stat("Sholat Wajib", "${prov.totalWajib}", Icons.mosque),
                        _stat("Sholat Sunnah", "${prov.totalSunnah}", Icons.star),
                        _stat("Infak", "Rp ${prov.totalInfak}", Icons.volunteer_activism),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// ================= LIST HARI =================
                  ...prov.list.map((d) {
                    final day = db.getRamadhanDay(d['tanggal']);
                    final puasa = d['puasa'] == 1;
                    final wajib = d['wajib'] ?? 0;
                    final sunnah = d['sunnah'] ?? 0;
                    final infak = d['infak'] ?? 0;

                    final parts = d['tanggal'].split('-');
                    final date = DateTime(
                      int.parse(parts[0]),
                      int.parse(parts[1]),
                      int.parse(parts[2]),
                    );

                    final isToday = today.year == date.year &&
                        today.month == date.month &&
                        today.day == date.day;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(18),
                      decoration: isToday ? _todayBox() : _cardBox(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          /// HEADER
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [

                              _badge("Hari ke-$day"),

                              _statusChip(puasa),
                            ],
                          ),

                          const SizedBox(height: 18),

                          /// ======== SHOLAT TITLE ========
                          const Center(
                            child: Text(
                              "SHOLAT",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),

                          const SizedBox(height: 12),

                          /// ======== CIRCLE PROGRESS ========
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [

                              _circleProgress(
                                wajib / 5,
                                "$wajib/5",
                              ),

                              const SizedBox(width: 30),

                              _circleProgress(
                                sunnah / 3,
                                "$sunnah/3",
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          /// LABEL WAJIB & SUNNAH
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Wajib",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                              SizedBox(width: 55),
                              Text(
                                "Sunnah",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          /// INFAK
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Infak",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                "Rp $infak",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 10),

                          Text(
                            d['tanggal'],
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
        ],
      ),
    );
  }

  /// ================= WIDGET =================

  Widget _badge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _statusChip(bool puasa) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: puasa
            ? Colors.green.withOpacity(0.25)
            : Colors.red.withOpacity(0.25),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        puasa ? "Puasa" : "Tidak Puasa",
        style: TextStyle(
          color: puasa ? Colors.green : Colors.red,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _circleProgress(double value, String text) {
    return SizedBox(
      width: 58,
      height: 58,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: value.clamp(0, 1),
            strokeWidth: 5,
            color: Colors.white,
            backgroundColor: Colors.white24,
          ),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _stat(String title, String val, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(title,
                style: const TextStyle(color: Colors.white70)),
          ),
          Text(val,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  /// ================= STYLE =================

  BoxDecoration _gradientBox() {
    return BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFF7E57C2), Color(0xFF9C27B0)],
      ),
      borderRadius: BorderRadius.circular(20),
    );
  }

  BoxDecoration _cardBox() {
    return BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFF8E24AA), Color(0xFF7E57C2)],
      ),
      borderRadius: BorderRadius.circular(20),
    );
  }

  BoxDecoration _todayBox() {
    return BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFF5E35B1), Color(0xFF8E24AA)],
      ),
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.deepPurple.withOpacity(0.35),
          blurRadius: 18,
        )
      ],
    );
  }
}